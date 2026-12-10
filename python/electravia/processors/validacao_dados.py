import re
def validar_dados(registro, dados):
    inconsistencias = []

    if not dados:
        return [{
            "tipo_inconsistencia": "DADOS_NAO_EXTRAIDOS",
            "descricao": "Não foi possível extrair os dados da página.",
        }]

    campos_obrigatorios = [
        "logradouro", "numero", "bairro", "cidade", "estado", "cep"
    ]

    for campo in campos_obrigatorios:
        if not dados.get(campo):
            inconsistencias.append({
                "tipo_inconsistencia": "CAMPO_OBRIGATORIO_AUSENTE",
                "descricao": f"Campo obrigatório ausente: {campo}.",
            })

    numero = dados.get("numero")
    if numero and numero != "S/N" and not re.fullmatch(r"\d+[A-Z]?", numero):
        inconsistencias.append({
            "tipo_inconsistencia": "NUMERO_INVALIDO",
            "descricao": f"Número de endereço fora do padrão: {numero}.",
        })

    return inconsistencias

