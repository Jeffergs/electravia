import re, xml.etree.ElementTree as ET
from urllib.parse import urljoin, urlparse
import requests, logging
from ..config.configuracoes import URL_ROBOTS, URL_BASE, DOMINIO_FONTE, TIMEOUT_REQUEST
from .http_client import SESSION

def obter_urls_sitemap():
    """Obtém somente URLs de fichas de eletropostos do domínio oficial."""
    urls_eletropostos = set()
    pendentes = [URL_ROBOTS]
    visitados = set()
    sitemaps_de_fallback = [
        urljoin(URL_BASE, "/sitemap.xml"),
        urljoin(URL_BASE, "/sitemap_index.xml"),
        urljoin(URL_BASE, "/sitemap-index.xml"),
    ]

    while pendentes:
        url = pendentes.pop()

        if url in visitados:
            continue
        visitados.add(url)

        try:
            resposta = SESSION.get(url, timeout=TIMEOUT_REQUEST)
            resposta.raise_for_status()

            if urlparse(url).path.lower().endswith("robots.txt"):
                sitemaps = re.findall(
                    r"(?im)^\s*Sitemap:\s*(\S+)",
                    resposta.text
                )
                pendentes.extend(sitemaps or sitemaps_de_fallback)
                continue

            raiz = ET.fromstring(resposta.content)
            nome_raiz = raiz.tag.rsplit("}", 1)[-1].lower()

            for elemento in raiz.iter():
                if not elemento.tag.lower().endswith("loc") or not elemento.text:
                    continue

                loc = elemento.text.strip()
                caminho = urlparse(loc).path.lower()

                # Índices e arquivos de sitemap devem ser percorridos.
                if (
                    caminho.endswith((".xml", ".xml.gz"))
                    or "sitemap" in caminho
                    or nome_raiz == "sitemapindex"
                ):
                    pendentes.append(loc)
                    continue

                parsed = urlparse(loc)
                dominio = parsed.netloc.lower().removeprefix("www.")

                # Não aceitar páginas de outros domínios nem páginas genéricas.
                if (
                    dominio == DOMINIO_FONTE
                    and parsed.path.lower().startswith("/eletroposto/")
                ):
                    urls_eletropostos.add(loc)

        except (requests.RequestException, ET.ParseError) as erro:
            logging.warning("Falha ao ler sitemap %s: %s", url, erro)

    return urls_eletropostos

def mapear_urls_por_id(urls):
    mapa = {}

    for url in urls:
        # Prioriza o identificador explícito da fonte (ocm123456 ou ocm-123456).
        correspondencia = re.search(r"ocm[-_]?(\d+)", url, flags=re.IGNORECASE)

        if correspondencia:
            identificador = correspondencia.group(1)
        else:
            numeros = re.findall(r"(?<!\d)(\d{4,})(?!\d)", url)
            if not numeros:
                continue
            identificador = numeros[-1]

        # Em caso de duplicidade, mantém uma única URL por identificador.
        mapa.setdefault(identificador, url)

    return mapa

