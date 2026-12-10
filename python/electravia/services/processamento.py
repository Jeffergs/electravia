import time
import requests
from ..config.configuracoes import MAX_TENTATIVAS, ESPERA_ENTRE_REGISTROS, ARQUIVO_LOG
from ..services.sitemap import obter_urls_sitemap, mapear_urls_por_id
from ..repositories.excel_leitor import ler_registros_planilha
from ..services.validacao_geografica import carregar_malha_ibge
from ..services.extracao_site import extrair_dados_eletroposto
from ..services.validacao_geografica import validar_coordenada_ibge
from ..processors.validacao_dados import validar_dados
from ..processors.tabelas import construir_todas_as_tabelas, validar_integridade_tabelas
from ..repositories.excel_exportador import exportar_tabelas_excel
from .http_client import logging
def processar_registro(registro, url, malha, coluna_nome, coluna_uf):
    tentativas = 0
    erro_final = None
    dados = None

    for tentativa in range(1, MAX_TENTATIVAS + 1):
        tentativas = tentativa
        try:
            dados = extrair_dados_eletroposto(url, registro)
            erro_final = None
            break
        except requests.HTTPError as erro:
            codigo = erro.response.status_code if erro.response is not None else None
            erro_final = str(erro)
            if codigo and 400 <= codigo < 500 and codigo != 429:
                break
        except (requests.RequestException, ValueError, KeyError, TypeError) as erro:
            erro_final = str(erro)
        except Exception as erro:
            erro_final = str(erro)
            logging.exception("Erro inesperado no ID %s", registro["id"])

        if tentativa < MAX_TENTATIVAS:
            time.sleep(ESPERA_ENTRE_TENTATIVAS)

    inconsistencias = []

    if dados:
        inconsistencias.extend(validar_dados(registro, dados))
        inconsistencias.extend(
            validar_coordenada_ibge(
                registro, dados, malha, coluna_nome, coluna_uf
            )
        )

    return {
        "registro": registro,
        "dados": dados,
        "inconsistencias": inconsistencias,
        "tentativas": tentativas,
        "erro": erro_final,
    }

