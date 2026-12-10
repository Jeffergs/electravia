import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from openpyxl import load_workbook, Workbook
from electravia.config.filtro_config import ARQUIVO_ENTRADA, ARQUIVO_SAIDA, PASTA_PROCESSADOS, TABELAS_SAIDA
from electravia.repositories.filtro_excel_leitor import ler_aba
from electravia.repositories.filtro_excel_exportador import criar_aba_saida
from electravia.processors.filtro_dados import filtrar_registros

def main():
    print("=" * 68); print("GERAÇÃO DA PLANILHA DE ELETROPOSTOS SEM INCONSISTÊNCIAS"); print("=" * 68)
    if not ARQUIVO_ENTRADA.exists():
        raise FileNotFoundError(f"Arquivo de entrada não encontrado: {ARQUIVO_ENTRADA}")
    print("\n1. Lendo a planilha processada...")
    wb_origem = load_workbook(ARQUIVO_ENTRADA, data_only=True, read_only=False)
    try:
        obrigatorias = {nome: colunas for nome, colunas in TABELAS_SAIDA.items()}
        obrigatorias["INCONSISTENCIAS"] = ["id_eletroposto"]
        dados = {nome: ler_aba(wb_origem, nome, colunas) for nome, colunas in obrigatorias.items()}
        print(f"Eletropostos na origem: {len(dados['T_ELV_ELETROPOSTO'])}")
        print(f"Inconsistências na origem: {len(dados['INCONSISTENCIAS'])}")
        print("\n2. Filtrando eletropostos sem inconsistências...")
        registros_saida, ids_com_inconsistencia = filtrar_registros(dados, TABELAS_SAIDA)
        aprovados = len(registros_saida["T_ELV_ELETROPOSTO"])
        print(f"Eletropostos aprovados: {aprovados}")
        print(f"Eletropostos excluídos: {len(dados['T_ELV_ELETROPOSTO'])-aprovados}")
        print("\n3. Registros selecionados para a nova planilha:")
        for nome, linhas in registros_saida.items(): print(f"{nome}: {len(linhas)}")
        print("\n4. Criando a nova planilha...")
        wb_saida = Workbook(); wb_saida.remove(wb_saida.active)
        for nome, colunas in TABELAS_SAIDA.items():
            criar_aba_saida(wb_saida, nome, colunas, registros_saida[nome], wb_origem[nome])
        PASTA_PROCESSADOS.mkdir(parents=True, exist_ok=True)
        wb_saida.save(ARQUIVO_SAIDA)
        print("\n" + "=" * 68); print("PROCESSAMENTO CONCLUÍDO"); print("=" * 68)
        print(f"Arquivo gerado: {ARQUIVO_SAIDA}"); print(f"Abas criadas: {len(wb_saida.sheetnames)}")
        print("Abas: " + ", ".join(wb_saida.sheetnames))
        if not aprovados: print("\nATENÇÃO: nenhum eletroposto foi aprovado; a planilha contém somente os cabeçalhos.")
    finally:
        wb_origem.close()

if __name__ == "__main__": main()
