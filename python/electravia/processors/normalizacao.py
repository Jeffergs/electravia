import re, unicodedata
from ..config.configuracoes import ABREVIACOES

def texto_limpo(valor):
    if valor is None:
        return None
    valor = re.sub(r"\s+", " ", str(valor)).strip()
    return valor or None

def remover_acentos(valor):
    valor = unicodedata.normalize("NFKD", str(valor))
    return "".join(c for c in valor if not unicodedata.combining(c))

def normalizar_comparacao(valor):
    if valor is None:
        return ""
    valor = remover_acentos(str(valor)).upper()
    valor = re.sub(r"[^A-Z0-9]", "", valor)
    return valor

def padronizar_abreviacoes(endereco):
    if not endereco:
        return None

    resultado = texto_limpo(endereco)
    for padrao, substituicao in ABREVIACOES.items():
        resultado = re.sub(
            padrao, substituicao, resultado,
            flags=re.IGNORECASE
        )
    return re.sub(r"\s+", " ", resultado).strip()

def normalizar_cep(cep):
    if not cep:
        return None

    numeros = re.sub(r"\D", "", str(cep))
    if len(numeros) != 8:
        return None
    return f"{numeros[:5]}-{numeros[5:]}"

def normalizar_estado(estado):
    if not estado:
        return None
    estado = texto_limpo(estado).upper()
    return estado if len(estado) == 2 else estado

def interpretar_endereco(endereco):
    """
    Interpreta o endereço composto retornado pelo site.
    A interpretação não altera a procedência: continua sendo
    ELETROPOSTOS_BRASIL.
    """
    resultado = {
        "logradouro": None,
        "numero": None,
        "complemento": None,
        "bairro": None,
    }

    if not endereco:
        return resultado

    texto = padronizar_abreviacoes(endereco)
    partes = [p.strip(" ,;-") for p in re.split(r"\s+-\s+", texto) if p.strip()]

    if partes:
        principal = partes[0]
        complemento_bairro = partes[1:]

        # Número no final do logradouro, inclusive S/N.
        match = re.match(
            r"^(.*?)(?:,\s*|\s+)(S/?N|SN|\d+[A-Z]?)$",
            principal,
            flags=re.IGNORECASE
        )

        if match:
            resultado["logradouro"] = texto_limpo(match.group(1))
            numero = match.group(2).upper()
            resultado["numero"] = "S/N" if numero in ("SN", "S/N") else numero
        else:
            resultado["logradouro"] = texto_limpo(principal)

        if complemento_bairro:
            resultado["bairro"] = texto_limpo(complemento_bairro[-1])
            if len(complemento_bairro) > 1:
                resultado["complemento"] = " - ".join(complemento_bairro[:-1])

    return resultado

