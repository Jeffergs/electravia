import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import time
from electravia.config.configuracoes import ARQUIVO_SAIDA, ARQUIVO_LOG, ESPERA_ENTRE_REGISTROS
from electravia.repositories.excel_leitor import ler_registros_planilha
from electravia.services.sitemap import obter_urls_sitemap, mapear_urls_por_id
from electravia.services.validacao_geografica import carregar_malha_ibge
from electravia.services.processamento import processar_registro
from electravia.processors.tabelas import construir_todas_as_tabelas, validar_integridade_tabelas
from electravia.repositories.excel_exportador import exportar_tabelas_excel

def main():
    inicio = time.time()
    resultados, registros_sem_url = [], []
    print("=" * 65); print("PROCESSAMENTO DOS ELETROPOSTOS"); print("=" * 65)
    print("\n1. Lendo registros da planilha...")
    registros = ler_registros_planilha(); print(f"Registros lidos: {len(registros)}")
    print("\n2. Obtendo URLs do sitemap...")
    urls_sitemap = obter_urls_sitemap(); mapa_urls = mapear_urls_por_id(urls_sitemap)
    print(f"URLs encontradas no sitemap: {len(urls_sitemap)}")
    if not urls_sitemap: raise RuntimeError(f"Nenhuma ficha encontrada no sitemap. Verifique acesso e log: {ARQUIVO_LOG}")
    if not mapa_urls: raise RuntimeError("Sitemap lido, mas nenhuma URL apresentou identificador.")
    registros_com_url = []
    for registro in registros:
        url = mapa_urls.get(str(registro["id"]))
        (registros_com_url if url else registros_sem_url).append((registro, url) if url else registro)
    print(f"Registros com URL: {len(registros_com_url)}"); print(f"Registros sem URL: {len(registros_sem_url)}")
    if not registros_com_url: raise RuntimeError("Nenhum ID da planilha foi associado a URL do sitemap.")
    print("\n3. Carregando malha municipal do IBGE...")
    malha, coluna_nome, coluna_uf = carregar_malha_ibge(); print(f"Municípios carregados: {len(malha)}")
    print("\n4. Processando páginas..."); total = len(registros_com_url)
    for indice, (registro, url) in enumerate(registros_com_url, start=1):
        print(f"[{indice}/{total}] ID {registro['id']} - {registro.get('name') or 'Sem nome'}")
        resultado = processar_registro(registro, url, malha, coluna_nome, coluna_uf); resultado["url"] = url; resultados.append(resultado)
        if resultado["erro"]: print(f"  Erro: {resultado['erro']}")
        else: print(f"  Extraído. Inconsistências: {len(resultado['inconsistencias'])}")
        time.sleep(ESPERA_ENTRE_REGISTROS)
    print("\n5. Montando as oito tabelas...")
    tabelas = construir_todas_as_tabelas(registros, resultados, registros_sem_url); validar_integridade_tabelas(tabelas)
    print("\n6. Exportando para novo arquivo Excel..."); exportar_tabelas_excel(tabelas)
    print("\n" + "=" * 65); print("RESUMO FINAL"); print("=" * 65)
    print(f"Registros originais: {len(registros)}"); print(f"Registros com URL: {len(registros_com_url)}"); print(f"Registros sem URL: {len(registros_sem_url)}")
    print(f"Registros com extração concluída: {sum(1 for x in resultados if x['dados'] is not None)}")
    print(f"Registros com erro de extração: {sum(1 for x in resultados if x['erro'] is not None)}")
    print(f"Endereços únicos: {len(tabelas['T_ELV_ENDERECO'][1])}"); print(f"Inconsistências registradas: {len(tabelas['INCONSISTENCIAS'][1])}")
    for nome, (_, linhas) in tabelas.items(): print(f"{nome}: {len(linhas)} registros")
    print(f"\nArquivo gerado: {ARQUIVO_SAIDA}"); print(f"Log: {ARQUIVO_LOG}"); print(f"Tempo total: {time.time()-inicio:.2f} segundos")

if __name__ == "__main__": main()
