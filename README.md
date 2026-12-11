# ElectraVia

Projeto acadêmico de estruturação e tratamento de dados de estações de recarga para veículos elétricos. O trabalho combina coleta de informações, tratamento e validação de dados com Python, organização relacional e consultas SQL em Oracle Database 11g.

O objetivo desta etapa foi preparar um conjunto consistente de dados de eletropostos brasileiros e utilizá-lo para alimentar parte do modelo relacional do ElectraVia.

## Visão geral

O fluxo foi dividido em quatro partes:

1. **Preparação da base:** obtenção da base pública original no Kaggle, disponibilizada em formato CSV, e importação para o Excel por meio do recurso Dados → De Texto/CSV. Durante a importação, foi selecionado o arquivo no diretório de origem, definido o ponto e vírgula (;) como delimitador e, em seguida, os dados foram carregados na planilha.
2. **Filtragem dos registros:**  seleção manual dos registros para manter apenas os eletropostos localizados no Brasil.
3. **Processamento automatizado:** extração de informações das páginas do Eletropostos Brasil, normalização de campos, enriquecimento de dados de endereço e validações geográficas.
4. **Revisão humana:** conferência dos resultados, correção de endereços e resolução manual de inconsistências restantes.
5. **Preparação e carga SQL:** separação dos dados finais em cinco arquivos CSV e elaboração de comandos `INSERT` e consultas SQL.

> **Importante:** os arquivos em `data/result/` representam o resultado final após o processamento em Python e a revisão manual. Eles não são gerados integralmente pelos scripts: a revisão, a separação das cinco planilhas e a exportação para CSV foram etapas manuais complementares.

## Tecnologias e ferramentas

- **Python:** automação da extração, processamento, normalização e validação dos dados.
- **Requests:** requisições HTTP às páginas e ao sitemap.
- **BeautifulSoup:** leitura e extração de informações do HTML.
- **JSON-LD:** extração de dados estruturados publicados nas páginas.
- **GeoPandas e Shapely:** validação espacial das coordenadas em relação aos limites municipais.
- **Geoapify:** consulta geográfica auxiliar, utilizada quando necessário para complementar informações como CEP.
- **Excel:** preparação inicial da base, revisão manual e organização das tabelas.
- **CSV:** armazenamento dos cinco conjuntos finais de dados.
- **Oracle SQL Developer Data Modeler:** elaboração do modelo físico e geração do DDL.
- **Oracle Database 11g / SQL Developer:** estruturação, povoamento e consultas SQL.
- **IA generativa:** apoio na elaboração dos comandos de inserção SQL a partir dos CSVs, com necessidade de conferência dos resultados.

## Fontes de dados

- **Base pública de estações de recarga:** conjunto inicial utilizado para identificar os registros brasileiros. A conversão para Excel e a filtragem por país foram realizadas manualmente.
- **Eletropostos Brasil:** fonte principal consultada para obter informações específicas das estações, por meio do sitemap e das páginas individuais.
- **Geoapify:** fonte auxiliar para consultas geográficas e complementação de informações de endereço quando necessário.
- **IBGE — Malha Municipal 2025:** referência geográfica utilizada na validação espacial de município e unidade federativa.

A malha municipal do IBGE é composta por arquivos relacionados do shapefile. Para a leitura correta, mantenha juntos os arquivos `.shp`, `.shx`, `.dbf`, `.prj` e demais arquivos auxiliares.

## Fluxo de tratamento dos dados

### 1. Preparação da base inicial

A base pública original foi convertida para Excel e filtrada manualmente para manter os registros referentes ao Brasil. A planilha preparada é utilizada como entrada do primeiro script.

### 2. Extração e processamento automatizado

O script `extrair_dados_eletroposto.py` coordena o primeiro fluxo:

- leitura dos registros da planilha de entrada;
- obtenção das URLs disponíveis no sitemap do Eletropostos Brasil;
- associação dos identificadores da base às páginas encontradas;
- extração de informações das páginas, incluindo dados estruturados em JSON-LD e informações de conectores;
- normalização de endereços, CEP, UF, padrões de conectores, corrente e potência;
- consulta auxiliar ao Geoapify quando necessária;
- validação geográfica com a malha municipal do IBGE;
- identificação e registro de inconsistências;
- deduplicação de endereços;
- montagem das tabelas de saída e validações de integridade;
- exportação da planilha processada.

O resultado é salvo em:

```text
data/processed/estações de carregamento br - 2025_PROCESSADO.xlsx
```

O processamento também utiliza o diretório `logs/` para registrar informações de execução.

### 3. Filtragem automatizada

O script `criar_planilha_eletropostos_validos.py` lê a planilha processada e seleciona os eletropostos que não possuem registros associados na aba `INCONSISTENCIAS`. Em seguida, mantém os registros relacionados de endereços, carregadores, conectores e associações.

O resultado é salvo em:

```text
data/processed/estações de carregamento br - 2025_PROCESSADO_SEM_INCONSISTENCIAS.xlsx
```

Essa planilha é uma saída intermediária do processo, ainda sujeita à revisão humana.

### 4. Revisão e preparação manual

Após a filtragem automatizada, foi realizada uma revisão manual para:

- conferir os registros selecionados;
- corrigir informações de endereço;
- identificar e resolver inconsistências remanescentes;
- separar as cinco abas relacionais em planilhas individuais;
- exportar cada planilha para CSV.

Os cinco arquivos CSV finais estão em `data/result/` e são a referência utilizada na preparação do DML.

## Resultado final dos dados

Os arquivos finais representam cinco tabelas relacionais:

| Arquivo | Conteúdo | Registros |
|---|---|---:|
| `T_ELV_ELETROPOSTO.csv` | Estações de recarga | 71 |
| `T_ELV_ENDERECO.csv` | Endereços das estações | 71 |
| `T_ELV_CARREGADOR.csv` | Carregadores associados às estações | 81 |
| `T_ELV_CONECTOR.csv` | Tipos de conectores | 4 |
| `T_ELV_CARREGADOR_CONECTOR.csv` | Associação entre carregadores e conectores, com potência e quantidade | 81 |

Os quantitativos acima correspondem às linhas de dados presentes nos CSVs deste repositório, sem contar os cabeçalhos.

### Atributos simulados

Alguns atributos operacionais não estavam disponíveis na fonte consultada e foram simulados para permitir a composição dos registros do modelo, como:

- método de desbloqueio;
- taxa de ociosidade;
- tolerância de ociosidade;
- status do carregador.

Esses valores são dados fictícios para fins acadêmicos e não devem ser interpretados como informações operacionais reais das estações.

## Modelagem e banco de dados

O modelo físico foi desenvolvido no Oracle SQL Developer Data Modeler. O arquivo DDL contém a definição das tabelas, chaves primárias, chaves estrangeiras, restrições e demais estruturas do modelo.


## Modelagem e banco de dados

O modelo físico do ElectraVia foi desenvolvido no **Oracle SQL Developer Data Modeler**, contemplando as entidades, seus atributos, chaves primárias, chaves estrangeiras, restrições e relacionamentos necessários à estruturação do banco de dados.

### Diagrama da modelagem física

A imagem abaixo apresenta a modelagem física completa do projeto.

![Modelagem Física do ElectraVia](docs/modelagem-fisica/modelagem-fisica.png)

Para melhor visualização da modelagem no navegador clique com o direto no mouse em cima dela e selecione a opção "abrir imagem em uma nova guia".

Os arquivos originais do projeto, incluindo a estrutura editável do Oracle SQL Developer Data Modeler, estão disponíveis em `docs/modelagem-fisica/projeto-data-modeler/`.

### Dicionário de dados

O dicionário de dados foi elaborado no **Oracle SQL Developer Data Modeler** e apresenta a documentação das tabelas que compõem o modelo relacional do ElectraVia.

O documento contém informações sobre:

- Descrição e finalidade de cada tabela;
- Nome e descrição dos atributos;
- Tipos de dados e obrigatoriedade dos campos;
- Chaves primárias e estrangeiras;
- Índices e restrições de integridade.

**Arquivos disponíveis:**

- [Dicionário de dados (PDF)](docs/dicionario-dados/dicionario-dados.pdf)
- [Relatório HTML do dicionário de dados](docs/dicionario-dados/html/AllTablesDetails_1_index.html)


### Scripts SQL

O projeto também contém scripts para criação da estrutura física, inserção dos dados e execução de consultas SQL.

| Arquivo | Finalidade |
|---|---|
| `database/electravia_ddl.sql` | Criação da estrutura física do banco de dados |
| `database/electravia_dml.sql` | Inserção dos dados e consultas SQL |


O DML contém consultas para:

1. listar eletropostos com endereço completo, município e UF;
2. contar eletropostos por estado;
3. contar carregadores por eletroposto;
4. agrupar conectores por padrão e tipo de corrente;
5. identificar carregadores com potência igual ou superior a 50 kW;
6. calcular a taxa média de ociosidade por método de desbloqueio;
7. listar eletropostos com tolerância de ociosidade de até dois minutos;
8. identificar a maior potência disponível em cada eletroposto.

**Atenção:** o DDL contém comandos `DROP TABLE ... CASCADE CONSTRAINTS` para permitir a recriação das tabelas. Esses comandos removem tabelas existentes e seus dados. Execute o script somente em um esquema de desenvolvimento ou ambiente que possa ser recriado, nunca em uma base com dados que precisem ser preservados.

## Estrutura do repositório

```text
ElectraVia/
├── README.md
├── .env.example
├── .gitignore
│
├── docs/
│   │── modelagem-fisica/
│   │    ├── modelagem-fisica.png
│   │    ├── modelagem-fisica.dmd
│   │    ├── script_electravia.ddl
│   │    └── projeto-data-modeler/
│   │        └── [arquivos originais do projeto]
│   │
│   └── dicionario-dados.pdf
│         └── html/
│             ├── AllTablesDetails_1.html
│             ├── AllTablesDetails_1_index.html
│             ├── AllTablesDetails_1_toc.html
│             ├── css/
│             │   ├── osddm_main.css
│             │   ├── osddm_toc_tree.css
│             │   └── osddm_vs.css
│             ├── js/
│             │   └── toc_filter.js
│             └── img/
│                 ├── disclosecollapsed_ena.png
│                 └── discloseexpanded_ena.png
│
│
├── data/
│   ├── raw/
│   │   └── estações de carregamento br - 2025.xlsx
│   ├── processed/
│   │   ├── estações de carregamento br - 2025_PROCESSADO.xlsx
│   │   └── estações de carregamento br - 2025_PROCESSADO_SEM_INCONSISTENCIAS.xlsx
│   ├── reference/
│   │   └── malha_ibge_2025/
│   └── result/
│       ├── T_ELV_ELETROPOSTO.csv
│       ├── T_ELV_ENDERECO.csv
│       ├── T_ELV_CARREGADOR.csv
│       ├── T_ELV_CONECTOR.csv
│       └── T_ELV_CARREGADOR_CONECTOR.csv
│
├── database/
│   ├── electravia_ddl.sql
│   └── electravia_dml.sql
│
├── logs/
│
└── python/
    ├── requirements.txt
    ├── scripts/
    │   ├── extrair_dados_eletroposto.py
    │   └── criar_planilha_eletropostos_validos.py
    └── electravia/
        ├── config/
        ├── processors/
        ├── repositories/
        └── services/
```

### Organização dos módulos Python

| Diretório | Responsabilidade |
|---|---|
| `config/` | Caminhos, parâmetros, variáveis de ambiente e definição das colunas |
| `services/` | Comunicação HTTP, sitemap, extração das páginas, geocodificação e validação geográfica |
| `processors/` | Normalização, validação, filtragem, montagem das tabelas e regras de negócio |
| `repositories/` | Leitura e exportação de planilhas Excel |
| `scripts/` | Pontos de entrada que coordenam a execução dos fluxos |

## Como executar

### Pré-requisitos

- Windows;
- Python instalado;
- Microsoft Excel instalado para o primeiro fluxo, que utiliza automação do Excel via `pywin32`;
- chave de API do Geoapify;
- acesso à internet;
- planilha de entrada e arquivos da malha municipal do IBGE posicionados nas pastas indicadas.

### 1. Configurar a chave de API

Na raiz do projeto, copie `.env.example` para um arquivo chamado `.env` e preencha a chave:

```env
GEOAPIFY_API_KEY=sua_chave_real
```

Não compartilhe nem versione o arquivo `.env`.

### 2. Criar e ativar o ambiente virtual

Execute os comandos a partir da raiz do repositório:

```powershell
py -m venv .venv
.venv\Scripts\Activate.ps1
```

### 3. Instalar as dependências

```powershell
python -m pip install --upgrade pip
pip install -r python/requirements.txt
```

### 4. Executar a extração e o processamento

```powershell
python python/scripts/extrair_dados_eletroposto.py
```

Esse comando gera a planilha processada em `data/processed/`.

### 5. Executar a filtragem automatizada

Depois que o primeiro script terminar:

```powershell
python python/scripts/criar_planilha_eletropostos_validos.py
```

Esse comando gera a planilha intermediária sem os eletropostos que possuem inconsistências registradas.

### 6. Realizar a revisão manual e preparar os CSVs

Revise a planilha gerada, faça as correções necessárias, separe as cinco tabelas em planilhas individuais e exporte-as para CSV. Salve os arquivos finais em `data/result/`.

Essa etapa manual é necessária para reproduzir o fluxo de preparação dos dados documentado neste projeto; ela não é executada automaticamente pelos dois scripts.

### 7. Executar os scripts SQL

No Oracle SQL Developer, conecte-se ao esquema de desenvolvimento e execute primeiro `database/electravia_ddl.sql`. Em seguida, execute `database/electravia_dml.sql` para inserir os registros e executar as consultas.

Confira o ambiente e os comandos destrutivos do DDL antes da execução.

## Segurança e versionamento

- Não publique `.env` nem chaves de API.
- O arquivo `.env.example` contém apenas o nome da variável necessária.
- Arquivos temporários, ambientes virtuais, logs e arquivos compilados Python não devem ser versionados.
- Os CSVs de `data/result/` são os dados finais utilizados no DML.
- Os dados simulados devem ser identificados como fictícios em qualquer análise ou apresentação.

## Escopo e limitações

Este é um projeto acadêmico. A coleta depende da disponibilidade e da estrutura das páginas da fonte externa, e os resultados refletem as informações encontradas e tratadas durante a execução. A revisão humana foi utilizada como etapa complementar de controle de qualidade.

O conjunto final documentado neste repositório contém dados de cinco tabelas relacionadas ao cadastro de eletropostos, endereços, carregadores e conectores. Ele não representa, por si só, o povoamento integral de todas as entidades previstas no modelo físico.
