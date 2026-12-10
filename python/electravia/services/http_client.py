import logging
import requests
from ..config.configuracoes import PASTA_LOGS, ARQUIVO_LOG

PASTA_LOGS.mkdir(parents=True, exist_ok=True)
logging.basicConfig(filename=ARQUIVO_LOG, level=logging.INFO, format="%(asctime)s | %(levelname)s | %(message)s", encoding="utf-8")
SESSION = requests.Session()
SESSION.headers.update({"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0 Safari/537.36"})
