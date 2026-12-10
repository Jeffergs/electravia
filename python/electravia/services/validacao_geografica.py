import geopandas as gpd
from shapely.geometry import Point
from ..config.configuracoes import ARQUIVO_MALHA_IBGE
from ..processors.normalizacao import texto_limpo, normalizar_comparacao

def carregar_malha_ibge():
    if not ARQUIVO_MALHA_IBGE.exists():
        raise FileNotFoundError(
            f"Malha municipal não encontrada: {ARQUIVO_MALHA_IBGE}"
        )

    malha = gpd.read_file(ARQUIVO_MALHA_IBGE)

    coluna_nome = next(
        (c for c in malha.columns if c.lower() in ("nm_mun", "name", "municipio")),
        None
    )
    coluna_uf = next(
        (c for c in malha.columns if c.lower() in ("sigla_uf", "uf")),
        None
    )

    if not coluna_nome or not coluna_uf:
        raise ValueError(
            "Não foi possível identificar as colunas de município e UF na malha IBGE."
        )

    malha = malha.to_crs("EPSG:4326")
    return malha, coluna_nome, coluna_uf

def validar_coordenada_ibge(registro, dados, malha, coluna_nome, coluna_uf):
    inconsistencias = []

    lat = registro.get("latitude")
    lon = registro.get("longitude")

    if lat is None or lon is None:
        return inconsistencias

    try:
        ponto = gpd.GeoDataFrame(
            {"geometry": [Point(lon, lat)]},
            crs="EPSG:4326"
        )
        resultado = gpd.sjoin(
            ponto,
            malha[[coluna_nome, coluna_uf, "geometry"]],
            how="left",
            predicate="within"
        )

        if resultado.empty or resultado.iloc[0][coluna_nome] is None:
            municipio_ibge = None
            uf_ibge = None
        else:
            municipio_ibge = texto_limpo(resultado.iloc[0][coluna_nome])
            uf_ibge = texto_limpo(resultado.iloc[0][coluna_uf])

        municipio_informado = dados.get("cidade") or registro.get("city")
        uf_informada = dados.get("estado") or registro.get("state_province")

        if municipio_ibge and municipio_informado:
            cidade_compativel = (
                normalizar_comparacao(municipio_ibge)
                == normalizar_comparacao(municipio_informado)
            )
            uf_compativel = (
                not uf_ibge or not uf_informada
                or normalizar_comparacao(uf_ibge)
                == normalizar_comparacao(uf_informada)
            )

            if not cidade_compativel or not uf_compativel:
                inconsistencias.append({
                    "tipo_inconsistencia": "DIVERGENCIA_GEOGRAFICA",
                    "descricao": (
                        f"Município/UF informado: {municipio_informado}/{uf_informada}. "
                        f"Município/UF identificado pela malha IBGE: "
                        f"{municipio_ibge}/{uf_ibge}. Coordenadas originais preservadas."
                    ),
                })

    except Exception as erro:
        inconsistencias.append({
            "tipo_inconsistencia": "FALHA_VALIDACAO_GEOGRAFICA",
            "descricao": f"Não foi possível validar as coordenadas: {erro}",
        })

    return inconsistencias

