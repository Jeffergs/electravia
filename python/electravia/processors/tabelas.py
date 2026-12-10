import random
from datetime import datetime
from ..config.configuracoes import (COLUNAS_ELETROPOSTO, COLUNAS_ENDERECO, COLUNAS_CARREGADOR, COLUNAS_CONECTOR, COLUNAS_CARREGADOR_CONECTOR, COLUNAS_INCONSISTENCIAS, COLUNAS_CONTROLE, COLUNAS_ORIGEM)
from .normalizacao import normalizar_comparacao

def criar_inconsistencia(registro, tipo, descricao, url=None):
    return {
        "linha_original": registro["linha_original"],
        "id_eletroposto": registro["id"],
        "tipo_inconsistencia": tipo,
        "descricao": descricao,
        "url_fonte": url,
        "st_resolucao": "PENDENTE",
    }

def gerar_tabelas_inconsistencias(resultados, registros_sem_url):
    linhas = []

    for item in registros_sem_url:
        linhas.append(criar_inconsistencia(
            item, "URL_NAO_ENCONTRADA",
            "ID não localizado no sitemap do Eletropostos Brasil."
        ))

    for resultado in resultados:
        registro = resultado["registro"]
        url = resultado.get("url")

        for inconsistencia in resultado.get("inconsistencias", []):
            linhas.append(criar_inconsistencia(
                registro,
                inconsistencia["tipo_inconsistencia"],
                inconsistencia["descricao"],
                url,
            ))

    return linhas

def adicionar_origem(lista, linha, tabela, id_destino, atributo,
                     procedencia, url):
    if not procedencia:
        return

    lista.append({
        "id_origem": len(lista) + 1,
        "linha_original": linha,
        "tabela_destino": tabela,
        "id_registro_destino": id_destino,
        "atributo": atributo,
        "procedencia": procedencia,
        "url_fonte": url,
        "dt_obtencao": datetime.now().isoformat(timespec="seconds"),
    })

def escolher_sem_sequencia_excessiva(opcoes, estado, chave, max_repeticoes=10):
    anterior = estado.get(chave)
    repeticoes = estado.get(f"{chave}_repeticoes", 0)

    disponiveis = [
        opcao for opcao in opcoes
        if not (opcao == anterior and repeticoes >= max_repeticoes)
    ]

    escolhido = random.choice(disponiveis or opcoes)

    if escolhido == anterior:
        repeticoes += 1
    else:
        repeticoes = 1

    estado[chave] = escolhido
    estado[f"{chave}_repeticoes"] = repeticoes
    return escolhido

def gerar_campos_simulados(estado_simulacao):
    metodo = escolher_sem_sequencia_excessiva(
        ["APLICATIVO", "RFID", "QR_CODE", "PLUG_AND_CHARGE"],
        estado_simulacao, "metodo"
    )

    taxa = escolher_sem_sequencia_excessiva(
        [round(random.uniform(1, 10), 2) for _ in range(30)],
        estado_simulacao, "taxa"
    )

    tolerancia = escolher_sem_sequencia_excessiva(
        [1, 2, 3, 4, 5],
        estado_simulacao, "tolerancia"
    )

    return metodo, taxa, tolerancia

def chave_identidade_endereco(dados):
    """
    A identidade exige logradouro, número, cidade e estado.
    CEP e bairro servem como validação complementar, não como
    requisito para criar uma segunda cópia do mesmo endereço.
    """
    campos_minimos = [
        dados.get("logradouro"),
        dados.get("numero"),
        dados.get("cidade"),
        dados.get("estado"),
    ]

    if not all(campos_minimos):
        return None

    return tuple(
        normalizar_comparacao(dados.get(campo))
        for campo in (
            "logradouro", "numero", "cidade", "estado"
        )
    )

def pontuacao_completude(dados):
    campos = [
        "cep", "logradouro", "numero", "complemento",
        "bairro", "cidade", "estado"
    ]
    return sum(bool(dados.get(campo)) for campo in campos)

def construir_todas_as_tabelas(registros, resultados, registros_sem_url):
    eletropostos = []
    enderecos_por_chave = {}
    origem = []
    controle = []
    inconsistencias = gerar_tabelas_inconsistencias(
        resultados, registros_sem_url
    )

    resultado_por_id = {
        item["registro"]["id"]: item for item in resultados
    }

    estado_simulacao = {}
    enderecos = []
    carregadores = []
    conectores = []
    carregador_conector = []
    conectores_por_padrao = {}
    perfil_status_por_eletroposto = {}

    for registro in registros:
        id_eletroposto = registro["id"]
        resultado = resultado_por_id.get(id_eletroposto)

        dados = resultado.get("dados") if resultado else None
        url = resultado.get("url") if resultado else None
        tentativas = resultado.get("tentativas", 0) if resultado else 0
        erro = resultado.get("erro") if resultado else None
        lista_inconsistencias = resultado.get("inconsistencias", []) if resultado else []

        id_endereco = None

        if dados:
            chave = chave_identidade_endereco(dados)

            if chave:
                if chave not in enderecos_por_chave:
                    id_endereco = len(enderecos_por_chave) + 1
                    enderecos_por_chave[chave] = {
                        "id_endereco": id_endereco,
                        "dados": dict(dados),
                        "pontuacao": pontuacao_completude(dados),
                    }
                else:
                    existente = enderecos_por_chave[chave]
                    id_endereco = existente["id_endereco"]

                    # Atualiza campos ausentes com dados melhores, mas mantém
                    # a coordenada original do primeiro registro associado.
                    if pontuacao_completude(dados) > existente["pontuacao"]:
                        dados_novos = dict(dados)
                        dados_novos["latitude"] = existente["dados"].get("latitude")
                        dados_novos["longitude"] = existente["dados"].get("longitude")
                        existente["dados"] = dados_novos
                        existente["pontuacao"] = pontuacao_completude(dados)

            adicionar_origem(
                origem, registro["linha_original"],
                "T_ELV_ELETROPOSTO", id_eletroposto,
                "nm_eletroposto",
                "ELETROPOSTOS_BRASIL" if dados.get("nome") else "PLANILHA_ORIGINAL",
                url,
            )

        # Simulações aprovadas para os campos do eletroposto.
        metodo, taxa, tolerancia = gerar_campos_simulados(estado_simulacao)

        # Status simulado: um registro lógico de carregador por eletroposto.
        # A página publica quantidades agregadas por tipo de conector, não a
        # identificação individual de cada equipamento físico.
        tomadas = dados.get("tomadas_potencia", []) if dados else []
        tomadas_validas = []

        for tomada in tomadas:
            padrao = tomada.get("padrao_conector")
            corrente = tomada.get("tipo_corrente")
            potencia = tomada.get("potencia_kw")
            quantidade = tomada.get("quantidade_conectores")

            if not padrao or corrente not in ("AC", "DC"):
                inconsistencias.append(criar_inconsistencia(
                    registro,
                    "DADO_CONECTOR_INVALIDO",
                    f"Linha de conector sem padrão ou corrente AC/DC válida: {tomada}",
                    url,
                ))
                continue

            if potencia is None or quantidade is None or quantidade <= 0:
                inconsistencias.append(criar_inconsistencia(
                    registro,
                    "DADO_CONECTOR_INCOMPLETO",
                    f"Potência ou quantidade ausente/inválida para o conector {padrao}: {tomada}",
                    url,
                ))
                continue

            tomadas_validas.append(tomada)

            chave_conector = normalizar_comparacao(padrao)
            if chave_conector not in conectores_por_padrao:
                id_conector = len(conectores_por_padrao) + 1
                conectores_por_padrao[chave_conector] = {
                    "id_conector": id_conector,
                    "tipo_corrente": corrente,
                    "padrao_conector": padrao,
                }
                adicionar_origem(
                    origem, registro["linha_original"],
                    "T_ELV_CONECTOR", id_conector,
                    "padrao_conector", "ELETROPOSTOS_BRASIL", url
                )
                adicionar_origem(
                    origem, registro["linha_original"],
                    "T_ELV_CONECTOR", id_conector,
                    "tipo_corrente", "ELETROPOSTOS_BRASIL", url
                )
            else:
                conector_existente = conectores_por_padrao[chave_conector]
                id_conector = conector_existente["id_conector"]
                if conector_existente["tipo_corrente"] != corrente:
                    inconsistencias.append(criar_inconsistencia(
                        registro,
                        "DIVERGENCIA_TIPO_CORRENTE_CONECTOR",
                        f"O padrão {padrao} foi identificado com correntes diferentes: "
                        f"{conector_existente['tipo_corrente']} e {corrente}.",
                        url,
                    ))
                    continue

            # Cada linha validada da tabela "Tomadas e potência" representa
            # uma configuração de carregador no modelo: padrão + potência +
            # quantidade. A quantidade de conectores permanece na associação.
            # Isso evita inventar a distribuição física dos conectores.
            id_carregador = len(carregadores) + 1

            if id_eletroposto not in perfil_status_por_eletroposto:
                perfil_status_por_eletroposto[id_eletroposto] = (
                    "MISTO" if len(tomadas_validas) > 1 and random.random() < 0.30
                    else "TODOS_DISPONIVEIS"
                )

            perfil = perfil_status_por_eletroposto[id_eletroposto]
            quantidade_carregadores_estacao = sum(
                1 for c in carregadores if str(c["id_eletroposto"]) == str(id_eletroposto)
            )

            if perfil == "TODOS_DISPONIVEIS":
                status = "DISPONIVEL"
            elif quantidade_carregadores_estacao == 0:
                status = "DISPONIVEL"
            elif quantidade_carregadores_estacao == 1:
                status = "EM_MANUTENÇÃO"
            else:
                status = random.choice(["DISPONIVEL", "EM_MANUTENÇÃO"])

            carregadores.append({
                "id_carregador": id_carregador,
                "id_eletroposto": int(id_eletroposto) if id_eletroposto.isdigit() else id_eletroposto,
                "st_carregador": status,
            })
            adicionar_origem(
                origem, registro["linha_original"],
                "T_ELV_CARREGADOR", id_carregador,
                "st_carregador", "SIMULADO", url
            )

            carregador_conector.append({
                "id_carregador": id_carregador,
                "id_conector": id_conector,
                "potencia_kw": potencia,
                "quantidade_conectores": quantidade,
            })

            adicionar_origem(
                origem, registro["linha_original"],
                "T_ELV_CARREGADOR_CONECTOR",
                f"{id_carregador}:{id_conector}",
                "potencia_kw", "ELETROPOSTOS_BRASIL", url
            )
            adicionar_origem(
                origem, registro["linha_original"],
                "T_ELV_CARREGADOR_CONECTOR",
                f"{id_carregador}:{id_conector}",
                "quantidade_conectores", "ELETROPOSTOS_BRASIL", url
            )

        if dados and not tomadas:
            inconsistencias.append(criar_inconsistencia(
                registro,
                "TABELA_TOMADAS_POTENCIA_NAO_ENCONTRADA",
                "A página foi extraída, mas a tabela de tomadas e potência não foi identificada.",
                url,
            ))

        eletropostos.append({
            "id_eletroposto": int(id_eletroposto) if id_eletroposto.isdigit() else id_eletroposto,
            "id_endereco": id_endereco,
            "nm_eletroposto": (
                dados.get("nome") if dados and dados.get("nome")
                else registro.get("name")
            ),
            "metodo_desbloqueio": metodo,
            "taxa_ociosidade": taxa,
            "tolerancia_ociosidade": tolerancia,
            "url_fonte": url,
        })

        # Procedência dos campos simulados, inclusive quando a extração falha.
        for campo in ("metodo_desbloqueio", "taxa_ociosidade", "tolerancia_ociosidade"):
            adicionar_origem(
                origem, registro["linha_original"],
                "T_ELV_ELETROPOSTO", id_eletroposto,
                campo, "SIMULADO", url
            )

        if not url:
            status_processamento = "ERRO_PERMANENTE"
        elif erro:
            status_processamento = "ERRO_PERMANENTE"
        elif lista_inconsistencias or any(
            i["id_eletroposto"] == id_eletroposto for i in inconsistencias
        ):
            status_processamento = "PROCESSADO_COM_INCONSISTENCIA"
        else:
            status_processamento = "PROCESSADO"

        controle.append({
            "linha_original": registro["linha_original"],
            "id_eletroposto": id_eletroposto,
            "st_processamento": status_processamento,
            "dt_processamento": datetime.now().isoformat(timespec="seconds"),
            "tentativas": tentativas,
        })

    # Materializa endereços após concluir a seleção da versão mais completa.
    for item in enderecos_por_chave.values():
        dados_endereco = item["dados"]
        id_endereco = item["id_endereco"]
        enderecos.append({
            "id_endereco": id_endereco,
            "cep": dados_endereco.get("cep"),
            "logradouro": dados_endereco.get("logradouro"),
            "numero": dados_endereco.get("numero"),
            "complemento": dados_endereco.get("complemento"),
            "bairro": dados_endereco.get("bairro"),
            "cidade": dados_endereco.get("cidade"),
            "estado": dados_endereco.get("estado"),
            "latitude": dados_endereco.get("latitude"),
            "longitude": dados_endereco.get("longitude"),
        })

    conectores = list(conectores_por_padrao.values())

    # A tabela associativa não pode conter o mesmo par carregador/conector.
    associacoes_unicas = {}
    for associacao in carregador_conector:
        chave = (associacao["id_carregador"], associacao["id_conector"])
        if chave not in associacoes_unicas:
            associacoes_unicas[chave] = dict(associacao)
        else:
            existente = associacoes_unicas[chave]
            # Se o mesmo padrão aparecer em mais de uma linha da fonte,
            # soma quantidades somente quando a potência for igual.
            if existente["potencia_kw"] == associacao["potencia_kw"]:
                existente["quantidade_conectores"] += associacao["quantidade_conectores"]
            else:
                # Potências distintas para o mesmo padrão não podem ser
                # fundidas; mantemos a associação separada apenas se o modelo
                # permitir. Como a chave não comporta isso, registramos erro.
                raise ValueError(
                    "O mesmo carregador/conector possui potências diferentes. "
                    "É necessário revisar a modelagem ou a fonte: "
                    f"{chave}."
                )

    carregador_conector = list(associacoes_unicas.values())

    tabelas = {
        "T_ELV_ELETROPOSTO": (COLUNAS_ELETROPOSTO, eletropostos),
        "T_ELV_ENDERECO": (COLUNAS_ENDERECO, enderecos),
        "T_ELV_CARREGADOR": (COLUNAS_CARREGADOR, carregadores),
        "T_ELV_CONECTOR": (COLUNAS_CONECTOR, conectores),
        "T_ELV_CARREGADOR_CONECTOR": (
            COLUNAS_CARREGADOR_CONECTOR, carregador_conector
        ),
        "INCONSISTENCIAS": (COLUNAS_INCONSISTENCIAS, inconsistencias),
        "CONTROLE_PROCESSAMENTO": (COLUNAS_CONTROLE, controle),
        "ORIGEM_DADOS": (COLUNAS_ORIGEM, origem),
    }

    return tabelas

def validar_integridade_tabelas(tabelas):
    eletropostos = tabelas["T_ELV_ELETROPOSTO"][1]
    enderecos = tabelas["T_ELV_ENDERECO"][1]
    carregadores = tabelas["T_ELV_CARREGADOR"][1]
    conectores = tabelas["T_ELV_CONECTOR"][1]
    associacoes = tabelas["T_ELV_CARREGADOR_CONECTOR"][1]

    def garantir_unicos(valores, descricao):
        if len(valores) != len(set(valores)):
            raise ValueError(f"Há duplicidade em {descricao}.")

    garantir_unicos([r["id_eletroposto"] for r in eletropostos], "id_eletroposto")
    garantir_unicos([r["id_endereco"] for r in enderecos], "id_endereco")
    garantir_unicos([r["id_carregador"] for r in carregadores], "id_carregador")
    garantir_unicos([r["id_conector"] for r in conectores], "id_conector")

    ids_endereco = {r["id_endereco"] for r in enderecos}
    ids_eletroposto = {r["id_eletroposto"] for r in eletropostos}
    ids_carregador = {r["id_carregador"] for r in carregadores}
    ids_conector = {r["id_conector"] for r in conectores}

    for eletroposto in eletropostos:
        id_endereco = eletroposto["id_endereco"]
        if id_endereco is not None and id_endereco not in ids_endereco:
            raise ValueError(
                f"Eletroposto {eletroposto['id_eletroposto']} referencia "
                f"endereço inexistente: {id_endereco}."
            )

    for carregador in carregadores:
        if carregador["id_eletroposto"] not in ids_eletroposto:
            raise ValueError(
                f"Carregador {carregador['id_carregador']} referencia "
                "eletroposto inexistente."
            )

    pares = []
    for associacao in associacoes:
        if associacao["id_carregador"] not in ids_carregador:
            raise ValueError("Associação referencia carregador inexistente.")
        if associacao["id_conector"] not in ids_conector:
            raise ValueError("Associação referencia conector inexistente.")
        if associacao["potencia_kw"] <= 0:
            raise ValueError("Potência deve ser maior que zero.")
        if associacao["quantidade_conectores"] <= 0:
            raise ValueError("Quantidade de conectores deve ser maior que zero.")
        pares.append((associacao["id_carregador"], associacao["id_conector"]))

    garantir_unicos(pares, "par id_carregador/id_conector")

    for conector in conectores:
        if conector["tipo_corrente"] not in ("AC", "DC"):
            raise ValueError(
                f"Tipo de corrente inválido no conector {conector['id_conector']}."
            )

    if len(eletropostos) == 0:
        raise ValueError("A tabela de eletropostos ficou vazia.")

