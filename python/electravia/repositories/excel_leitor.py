from ..config.configuracoes import ARQUIVO_ORIGINAL, ABA_ORIGINAL, COLUNAS_ORIGINAIS, FATOR_COORDENADAS
from ..processors.normalizacao import texto_limpo

def ler_registros_planilha():
    import win32com.client as win32
    if not ARQUIVO_ORIGINAL.exists():
        raise FileNotFoundError(ARQUIVO_ORIGINAL)

    excel = win32.DispatchEx("Excel.Application")
    excel.Visible = False
    excel.DisplayAlerts = False
    workbook = None

    try:
        workbook = excel.Workbooks.Open(str(ARQUIVO_ORIGINAL))
        worksheet = workbook.Worksheets(ABA_ORIGINAL)
        valores = worksheet.UsedRange.Value

        if not valores or len(valores) < 2:
            raise ValueError("A aba original não contém registros.")

        cabecalhos = [str(v).strip() if v is not None else "" for v in valores[0]]
        indices = {nome: cabecalhos.index(nome) for nome in COLUNAS_ORIGINAIS}

        registros = []
        for numero_linha, linha in enumerate(valores[1:], start=2):
            if not linha:
                continue

            registro = {
                "linha_original": numero_linha,
                "id": texto_limpo(linha[indices["id"]]),
                "name": texto_limpo(linha[indices["name"]]),
                "city": texto_limpo(linha[indices["city"]]),
                "state_province": texto_limpo(linha[indices["state_province"]]),
                "latitude": linha[indices["latitude"]],
                "longitude": linha[indices["longitude"]],
            }

            if not registro["id"]:
                continue

            try:
                registro["id"] = str(int(float(registro["id"])))
            except (TypeError, ValueError):
                registro["id"] = str(registro["id"])

            registro["latitude"] = (
                float(registro["latitude"]) / FATOR_COORDENADAS
                if registro["latitude"] is not None else None
            )
            registro["longitude"] = (
                float(registro["longitude"]) / FATOR_COORDENADAS
                if registro["longitude"] is not None else None
            )

            registros.append(registro)

        return registros

    finally:
        if workbook is not None:
            workbook.Close(SaveChanges=False)
        excel.Quit()

