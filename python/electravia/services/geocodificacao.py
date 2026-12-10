import logging
import requests
from ..config.configuracoes import GEOAPIFY_API_KEY
from .http_client import SESSION
from ..processors.normalizacao import normalizar_cep, texto_limpo

def consultar_geoapify(latitude, longitude, cep_site=None, bairro_site=None):
    resultado = {
        "cep": normalizar_cep(cep_site),
        "bairro": texto_limpo(bairro_site),
        "fonte_cep": "ELETROPOSTOS_BRASIL" if normalizar_cep(cep_site) else None,
        "fonte_bairro": "ELETROPOSTOS_BRASIL" if texto_limpo(bairro_site) else None,
    }

    # Não consultar quando os dois campos já estão preenchidos.
    if resultado["cep"] and resultado["bairro"]:
        return resultado

    if not GEOAPIFY_API_KEY or latitude is None or longitude is None:
        return resultado

    try:
        resposta = SESSION.get(
            "https://api.geoapify.com/v1/geocode/reverse",
            params={
                "lat": latitude,
                "lon": longitude,
                "format": "json",
                "lang": "pt",
                "country": "Brazil",
                "limit": 1,
                "apiKey": GEOAPIFY_API_KEY,
            },
            timeout=20,
        )
        resposta.raise_for_status()
        dados = resposta.json().get("results", [])

        if not dados:
            return resultado

        item = dados[0]

        if not resultado["cep"]:
            cep_geo = normalizar_cep(item.get("postcode"))
            if cep_geo:
                resultado["cep"] = cep_geo
                resultado["fonte_cep"] = "GEOAPIFY"

        if not resultado["bairro"]:
            bairro_geo = (
                item.get("suburb")
                or item.get("neighbourhood")
            )
            if bairro_geo:
                resultado["bairro"] = texto_limpo(bairro_geo)
                resultado["fonte_bairro"] = "GEOAPIFY"

    except requests.RequestException as erro:
        logging.warning(
            "Geoapify falhou para %s,%s: %s",
            latitude, longitude, erro
        )

    return resultado

