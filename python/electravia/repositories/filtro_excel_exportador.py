from copy import copy
from openpyxl.utils import get_column_letter

def criar_aba_saida(wb_saida, nome_aba, colunas, registros, ws_origem=None):
    ws = wb_saida.create_sheet(nome_aba)
    ws.append(colunas)

    # Preserva a aparência básica do cabeçalho da aba original.
    if ws_origem is not None and ws_origem.max_row >= 1:
        cabecalhos_origem = {
            str(c.value).strip(): c
            for c in ws_origem[1]
            if c.value is not None
        }
        for indice, nome_coluna in enumerate(colunas, start=1):
            celula_origem = cabecalhos_origem.get(nome_coluna)
            celula_destino = ws.cell(row=1, column=indice)
            if celula_origem is not None:
                if celula_origem.has_style:
                    celula_destino._style = copy(celula_origem._style)
                if celula_origem.number_format:
                    celula_destino.number_format = celula_origem.number_format

        # Preserva larguras das colunas quando possível.
        if ws_origem is not None:
            for indice, nome_coluna in enumerate(colunas, start=1):
                origem_indice = next(
                    (
                        c.column
                        for c in ws_origem[1]
                        if c.value is not None and str(c.value).strip() == nome_coluna
                    ),
                    None,
                )
                if origem_indice:
                    letra_origem = get_column_letter(origem_indice)
                    letra_destino = get_column_letter(indice)
                    largura = ws_origem.column_dimensions[letra_origem].width
                    if largura:
                        ws.column_dimensions[letra_destino].width = largura

    # Os registros são escritos na ordem definida pelo esquema de saída.
    for registro in registros:
        ws.append([registro.get(coluna) for coluna in colunas])

    ws.freeze_panes = "A2"
    ws.auto_filter.ref = ws.dimensions
    ws.sheet_view.showGridLines = False
    return ws

