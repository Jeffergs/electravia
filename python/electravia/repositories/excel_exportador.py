import shutil
from ..config.configuracoes import ARQUIVO_ORIGINAL, ARQUIVO_SAIDA

def exportar_tabelas_excel(tabelas):
    import win32com.client as win32
    if not ARQUIVO_ORIGINAL.exists():
        raise FileNotFoundError(ARQUIVO_ORIGINAL)

    if ARQUIVO_SAIDA.exists():
        ARQUIVO_SAIDA.unlink()

    shutil.copy2(ARQUIVO_ORIGINAL, ARQUIVO_SAIDA)

    excel = win32.DispatchEx("Excel.Application")
    excel.Visible = False
    excel.DisplayAlerts = False
    workbook = None

    try:
        workbook = excel.Workbooks.Open(str(ARQUIVO_SAIDA))

        for nome_aba, (colunas, linhas) in tabelas.items():
            try:
                worksheet = workbook.Worksheets(nome_aba)
                worksheet.Cells.Clear()
            except Exception:
                worksheet = workbook.Worksheets.Add()
                worksheet.Name = nome_aba

            matriz = [colunas]
            for linha in linhas:
                matriz.append([linha.get(coluna) for coluna in colunas])

            quantidade_linhas = len(matriz)
            quantidade_colunas = len(colunas)

            worksheet.Range(
                worksheet.Cells(1, 1),
                worksheet.Cells(quantidade_linhas, quantidade_colunas)
            ).Value = tuple(tuple(linha) for linha in matriz)

            worksheet.Rows(1).Font.Bold = True
            worksheet.Columns.AutoFit()

        workbook.Save()

    finally:
        if workbook is not None:
            workbook.Close(SaveChanges=True)
        excel.Quit()

