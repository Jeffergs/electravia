from pathlib import Path
from urllib.parse import urljoin, urlparse
import os
from dotenv import load_dotenv

ROOT_DIR = Path(__file__).resolve().parents[3]
PASTA_DADOS = ROOT_DIR / "data"
PASTA_RAW = PASTA_DADOS / "raw"
PASTA_PROCESSADOS = PASTA_DADOS / "processed"
PASTA_REFERENCIAS = PASTA_DADOS / "reference"
PASTA_LOGS = ROOT_DIR / "logs"
ARQUIVO_ORIGINAL = PASTA_RAW / "estações de carregamento br - 2025.xlsx"
ABA_ORIGINAL = "charging_stations_2025_world (2"
ARQUIVO_ENV = ROOT_DIR / ".env"
ARQUIVO_MALHA_IBGE = PASTA_REFERENCIAS / "malha_ibge_2025" / "BR_Municipios_2025.shp"
ARQUIVO_SAIDA = PASTA_PROCESSADOS / f"{ARQUIVO_ORIGINAL.stem}_PROCESSADO.xlsx"
ARQUIVO_LOG = PASTA_LOGS / "processamento_eletropostos.log"
URL_BASE = "https://www.eletrospostosbrasil.com.br"
DOMINIO_FONTE = urlparse(URL_BASE).netloc.lower().removeprefix("www.")
URL_ROBOTS = urljoin(URL_BASE, "/robots.txt")
MAX_TENTATIVAS = 3
ESPERA_ENTRE_TENTATIVAS = 5
ESPERA_ENTRE_REGISTROS = 2
TIMEOUT_REQUEST = 30
RAIO_TOLERANCIA_GEO = 0
FATOR_COORDENADAS = 1_000_000

ABREVIACOES = {r"\bR\b":"Rua", r"\bR\.\b":"Rua", r"\bAV\b":"Avenida", r"\bAV\.\b":"Avenida", r"\bROD\b":"Rodovia", r"\bROD\.\b":"Rodovia", r"\bEST\b":"Estrada", r"\bEST\.\b":"Estrada", r"\bAL\b":"Alameda", r"\bTV\b":"Travessa", r"\bPCA\b":"Praça", r"\bPC\b":"Praça"}
COLUNAS_ORIGINAIS = ["id", "name", "city", "state_province", "latitude", "longitude"]
COLUNAS_ELETROPOSTO = ["id_eletroposto", "id_endereco", "nm_eletroposto", "metodo_desbloqueio", "taxa_ociosidade", "tolerancia_ociosidade", "url_fonte"]
COLUNAS_ENDERECO = ["id_endereco", "cep", "logradouro", "numero", "complemento", "bairro", "cidade", "estado", "latitude", "longitude"]
COLUNAS_CARREGADOR = ["id_carregador", "id_eletroposto", "st_carregador"]
COLUNAS_CONECTOR = ["id_conector", "tipo_corrente", "padrao_conector"]
COLUNAS_CARREGADOR_CONECTOR = ["id_carregador", "id_conector", "potencia_kw", "quantidade_conectores"]
COLUNAS_INCONSISTENCIAS = ["linha_original", "id_eletroposto", "tipo_inconsistencia", "descricao", "url_fonte", "st_resolucao"]
COLUNAS_CONTROLE = ["linha_original", "id_eletroposto", "st_processamento", "dt_processamento", "tentativas"]
COLUNAS_ORIGEM = ["id_origem", "linha_original", "tabela_destino", "id_registro_destino", "atributo", "procedencia", "url_fonte", "dt_obtencao"]

load_dotenv(ARQUIVO_ENV)
GEOAPIFY_API_KEY = os.getenv("GEOAPIFY_API_KEY")
