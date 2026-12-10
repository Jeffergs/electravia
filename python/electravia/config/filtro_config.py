from pathlib import Path
ROOT_DIR = Path(__file__).resolve().parents[3]
PASTA_PROCESSADOS = ROOT_DIR / "data" / "processed"
ARQUIVO_ENTRADA = PASTA_PROCESSADOS / "estações de carregamento br - 2025_PROCESSADO.xlsx"
ARQUIVO_SAIDA = PASTA_PROCESSADOS / f"{ARQUIVO_ENTRADA.stem}_SEM_INCONSISTENCIAS.xlsx"
TABELAS_SAIDA = {
 "T_ELV_ELETROPOSTO": ["id_eletroposto", "id_endereco", "nm_eletroposto", "metodo_desbloqueio", "taxa_ociosidade", "tolerancia_ociosidade", "url_fonte"],
 "T_ELV_ENDERECO": ["id_endereco", "cep", "logradouro", "numero", "complemento", "bairro", "cidade", "estado", "latitude", "longitude"],
 "T_ELV_CARREGADOR": ["id_carregador", "id_eletroposto", "st_carregador"],
 "T_ELV_CONECTOR": ["id_conector", "tipo_corrente", "padrao_conector"],
 "T_ELV_CARREGADOR_CONECTOR": ["id_carregador", "id_conector", "potencia_kw", "quantidade_conectores"],
}
