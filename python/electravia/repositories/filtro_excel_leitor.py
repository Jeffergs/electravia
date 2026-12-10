from openpyxl import load_workbook

def ler_aba(wb, nome_aba, colunas_obrigatorias):
    if nome_aba not in wb.sheetnames:
        raise ValueError(f"A aba obrigatória '{nome_aba}' não existe na planilha.")

    ws = wb[nome_aba]
    valores = list(ws.iter_rows(values_only=True))

    if not valores:
        raise ValueError(f"A aba '{nome_aba}' está vazia, inclusive sem cabeçalho.")

    cabecalhos = [str(v).strip() if v is not None else "" for v in valores[0]]
    indices = {}

    for coluna in colunas_obrigatorias:
        if coluna not in cabecalhos:
            raise ValueError(
                f"A coluna '{coluna}' não foi encontrada na aba '{nome_aba}'. "
                f"Cabeçalhos encontrados: {cabecalhos}"
            )
        indices[coluna] = cabecalhos.index(coluna)

    registros = []
    for linha in valores[1:]:
        if not any(valor is not None for valor in linha):
            continue
        registro = {
            coluna: linha[indice] if indice < len(linha) else None
            for coluna, indice in indices.items()
        }
        registros.append(registro)

    return registros

