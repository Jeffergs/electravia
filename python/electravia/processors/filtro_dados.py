def normalizar_id(valor):
    """Normaliza IDs numéricos para permitir comparação entre abas."""
    if valor is None or valor == "":
        return None

    if isinstance(valor, float) and valor.is_integer():
        return int(valor)

    if isinstance(valor, str):
        valor = valor.strip()
        if not valor:
            return None
        try:
            numero = float(valor)
            if numero.is_integer():
                return int(numero)
        except ValueError:
            return valor

    return valor

def filtrar_registros(dados, tabelas_saida):
    eletropostos = dados["T_ELV_ELETROPOSTO"]
    enderecos = dados["T_ELV_ENDERECO"]
    carregadores = dados["T_ELV_CARREGADOR"]
    conectores = dados["T_ELV_CONECTOR"]
    associacoes = dados["T_ELV_CARREGADOR_CONECTOR"]
    inconsistencias = dados["INCONSISTENCIAS"]

    ids_com_inconsistencia = {normalizar_id(r["id_eletroposto"]) for r in inconsistencias if normalizar_id(r["id_eletroposto"]) is not None}
    eletropostos_validos = [r for r in eletropostos if normalizar_id(r["id_eletroposto"]) is not None and normalizar_id(r["id_eletroposto"]) not in ids_com_inconsistencia]
    ids_eletropostos_validos = {normalizar_id(r["id_eletroposto"]) for r in eletropostos_validos}

    ids_enderecos_utilizados = {normalizar_id(r["id_endereco"]) for r in eletropostos_validos if normalizar_id(r["id_endereco"]) is not None}
    enderecos_validos = [r for r in enderecos if normalizar_id(r["id_endereco"]) in ids_enderecos_utilizados]
    ids_enderecos_existentes = {normalizar_id(r["id_endereco"]) for r in enderecos_validos}
    for r in eletropostos_validos:
        id_endereco = normalizar_id(r["id_endereco"])
        if id_endereco is not None and id_endereco not in ids_enderecos_existentes:
            raise ValueError(f"Integridade referencial inválida: eletroposto {r['id_eletroposto']} referencia endereço {r['id_endereco']} inexistente.")

    carregadores_validos = [r for r in carregadores if normalizar_id(r["id_eletroposto"]) in ids_eletropostos_validos]
    ids_carregadores_validos = {normalizar_id(r["id_carregador"]) for r in carregadores_validos if normalizar_id(r["id_carregador"]) is not None}
    ids_conectores_origem = {normalizar_id(r["id_conector"]) for r in conectores if normalizar_id(r["id_conector"]) is not None}
    associacoes_validas = [r for r in associacoes if normalizar_id(r["id_carregador"]) in ids_carregadores_validos and normalizar_id(r["id_conector"]) in ids_conectores_origem]
    ids_conectores_utilizados = {normalizar_id(r["id_conector"]) for r in associacoes_validas}
    conectores_validos = [r for r in conectores if normalizar_id(r["id_conector"]) in ids_conectores_utilizados]
    ids_conectores_finais = {normalizar_id(r["id_conector"]) for r in conectores_validos}
    for r in associacoes_validas:
        if normalizar_id(r["id_carregador"]) not in ids_carregadores_validos: raise ValueError("Associação aponta para carregador inexistente.")
        if normalizar_id(r["id_conector"]) not in ids_conectores_finais: raise ValueError("Associação aponta para conector inexistente.")

    return {
      "T_ELV_ELETROPOSTO": eletropostos_validos,
      "T_ELV_ENDERECO": enderecos_validos,
      "T_ELV_CARREGADOR": carregadores_validos,
      "T_ELV_CONECTOR": conectores_validos,
      "T_ELV_CARREGADOR_CONECTOR": associacoes_validas,
    }, ids_com_inconsistencia
