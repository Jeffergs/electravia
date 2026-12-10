import json, re, requests
from bs4 import BeautifulSoup
from ..config.configuracoes import TIMEOUT_REQUEST
from .http_client import SESSION
from ..processors.normalizacao import texto_limpo, remover_acentos, normalizar_comparacao, interpretar_endereco, normalizar_estado, normalizar_cep
from .geocodificacao import consultar_geoapify

ALIASES_COLUNAS_CONECTOR = {
    "conector": ("conector", "tipo de conector", "tomada", "padrão", "padrao"),
    "corrente": ("corrente", "tipo de corrente", "alimentação", "alimentacao"),
    "potencia": ("potência", "potencia", "potência máxima", "potencia maxima"),
    "quantidade": ("quantidade", "qtd", "nº", "numero", "número"),
}

PADROES_CONECTOR = {
    "CCS2": "CCS2",
    "COMBO2": "CCS2",
    "COMBOCCS2": "CCS2",
    "CHADEMO": "CHADEMO",
    "TYPE2": "TYPE_2",
    "TIPO2": "TYPE_2",
    "MENNEKES": "TYPE_2",
    "TYPE1": "TYPE_1",
    "TIPO1": "TYPE_1",
    "J1772": "TYPE_1",
    "GBT": "GB_T",
    "GB/T": "GB_T",
    "TESLA": "TESLA",
    "NACS": "NACS",
    "SCAME": "SCAME",
}



def extrair_json_ld(soup):
    encontrados = []

    for script_tag in soup.find_all("script", type="application/ld+json"):
        conteudo = script_tag.string or script_tag.get_text()
        if not conteudo:
            continue

        try:
            dados = json.loads(conteudo)
        except json.JSONDecodeError:
            continue

        fila = dados if isinstance(dados, list) else [dados]
        while fila:
            objeto = fila.pop(0)
            if not isinstance(objeto, dict):
                continue

            grafo = objeto.get("@graph")
            if isinstance(grafo, list):
                fila.extend(grafo)

            tipo = objeto.get("@type", [])
            tipos = [tipo] if isinstance(tipo, str) else tipo
            if any(t in ("Place", "LocalBusiness", "Electrician") for t in tipos):
                encontrados.append(objeto)

    return encontrados

def normalizar_cabecalho_tabela(valor):
    valor = remover_acentos(texto_limpo(valor) or "").lower()
    return re.sub(r"[^a-z0-9º]", "", valor)

def identificar_colunas_tabela(cabecalhos):
    normalizados = [normalizar_cabecalho_tabela(c) for c in cabecalhos]
    mapa = {}

    for campo, aliases in ALIASES_COLUNAS_CONECTOR.items():
        aliases_norm = [normalizar_cabecalho_tabela(a) for a in aliases]
        for indice, cabecalho in enumerate(normalizados):
            if any(alias == cabecalho or alias in cabecalho for alias in aliases_norm):
                mapa[campo] = indice
                break

    return mapa

def extrair_numero_potencia(valor):
    if not valor:
        return None

    texto = remover_acentos(str(valor)).upper().replace(",", ".")
    match = re.search(r"(\d+(?:\.\d+)?)\s*(KW|K W|W)?\b", texto)
    if not match:
        return None

    numero = float(match.group(1))
    unidade = (match.group(2) or "KW").replace(" ", "")
    if unidade == "W":
        numero /= 1000

    return round(numero, 3)

def extrair_quantidade(valor):
    if valor is None:
        return None

    match = re.search(r"\d+", str(valor))
    return int(match.group()) if match else None

def normalizar_padrao_conector(valor):
    if not valor:
        return None

    texto = texto_limpo(valor)
    chave = normalizar_comparacao(texto)

    for trecho, padrao in PADROES_CONECTOR.items():
        if normalizar_comparacao(trecho) == chave:
            return padrao

    # Reconhece padrões conhecidos mesmo quando acompanhados de descrição.
    for trecho, padrao in PADROES_CONECTOR.items():
        if normalizar_comparacao(trecho) in chave:
            return padrao

    # Mantém padrão não catalogado, normalizado, para não perder o dado da fonte.
    return re.sub(r"\s+", "_", remover_acentos(texto).upper()).strip("_")

def normalizar_tipo_corrente(valor, padrao=None):
    texto = normalizar_comparacao(valor)

    if texto in ("AC", "CA", "ALTERNADA", "CORRENTEALTERNADA"):
        return "AC"
    if texto in ("DC", "CC", "CONTINUA", "CORRENTECONTINUA"):
        return "DC"

    # Inferência restrita a padrões cujo tipo é tecnicamente inequívoco.
    padrao_norm = normalizar_comparacao(padrao)
    if padrao_norm in {"CCS2", "CHADEMO", "GBT", "NACS"}:
        return "DC"
    if padrao_norm in {"TYPE1", "TYPE2", "SCAME"}:
        return "AC"

    return None

def extrair_tomadas_potencia(soup):
    """Extrai linhas da tabela de conectores sem presumir quantidades ausentes."""
    encontrados = []

    for tabela in soup.find_all("table"):
        linhas = tabela.find_all("tr")
        if not linhas:
            continue

        cabecalhos = [celula.get_text(" ", strip=True)
                      for celula in linhas[0].find_all(["th", "td"])]
        mapa = identificar_colunas_tabela(cabecalhos)

        # A tabela precisa identificar conector e pelo menos potência ou quantidade.
        if "conector" not in mapa or not ({"potencia", "quantidade"} & set(mapa)):
            continue

        for linha in linhas[1:]:
            celulas = [c.get_text(" ", strip=True)
                       for c in linha.find_all(["td", "th"])]
            if not celulas:
                continue

            def valor_celula(campo):
                indice = mapa.get(campo)
                return celulas[indice] if indice is not None and indice < len(celulas) else None

            nome_original = texto_limpo(valor_celula("conector"))
            if not nome_original:
                continue

            padrao = normalizar_padrao_conector(nome_original)
            corrente = normalizar_tipo_corrente(valor_celula("corrente"), padrao)
            potencia = extrair_numero_potencia(valor_celula("potencia"))
            quantidade = extrair_quantidade(valor_celula("quantidade"))

            encontrados.append({
                "conector_original": nome_original,
                "padrao_conector": padrao,
                "tipo_corrente": corrente,
                "potencia_kw": potencia,
                "quantidade_conectores": quantidade,
            })

    # Remove linhas repetidas idênticas sem eliminar quantidades distintas.
    unicos = []
    chaves = set()
    for item in encontrados:
        chave = (
            item["padrao_conector"], item["tipo_corrente"],
            item["potencia_kw"], item["quantidade_conectores"]
        )
        if chave not in chaves:
            chaves.add(chave)
            unicos.append(item)

    return unicos

def extrair_dados_eletroposto(url, registro):
    resposta = SESSION.get(url, timeout=TIMEOUT_REQUEST)
    resposta.raise_for_status()

    soup = BeautifulSoup(resposta.text, "html.parser")
    objetos = extrair_json_ld(soup)

    objeto = objetos[0] if objetos else {}
    endereco_obj = objeto.get("address", {})

    if isinstance(endereco_obj, list):
        endereco_obj = endereco_obj[0] if endereco_obj else {}

    if not isinstance(endereco_obj, dict):
        endereco_obj = {}

    nome = texto_limpo(objeto.get("name"))

    endereco_composto = (
        endereco_obj.get("streetAddress")
        or soup.select_one("[itemprop='streetAddress']")
    )
    if hasattr(endereco_composto, "get_text"):
        endereco_composto = endereco_composto.get_text(" ", strip=True)

    campos = interpretar_endereco(endereco_composto)

    cidade = texto_limpo(
        endereco_obj.get("addressLocality")
        or registro.get("city")
    )
    estado = normalizar_estado(
        endereco_obj.get("addressRegion")
        or registro.get("state_province")
    )
    cep_site = normalizar_cep(endereco_obj.get("postalCode"))

    bairro_site = campos.get("bairro")

    geo = consultar_geoapify(
        registro["latitude"],
        registro["longitude"],
        cep_site=cep_site,
        bairro_site=bairro_site,
    )

    tomadas_potencia = extrair_tomadas_potencia(soup)

    dados = {
        "nome": nome or registro["name"],
        "logradouro": campos["logradouro"],
        "numero": campos["numero"],
        "complemento": campos["complemento"],
        "bairro": geo["bairro"],
        "cidade": cidade,
        "estado": estado,
        "cep": geo["cep"],
        "latitude": registro["latitude"],
        "longitude": registro["longitude"],
        "fonte_cep": geo["fonte_cep"],
        "fonte_bairro": geo["fonte_bairro"],
        "tomadas_potencia": tomadas_potencia,
        "url_fonte": url,
    }

    # Não descartar registro por endereço incompleto.
    return dados

