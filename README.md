<div align="center">

# ⚡ ElectraVia

![Python](https://img.shields.io/badge/Python-Automation-blue?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Data_Processing-Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![GeoPandas](https://img.shields.io/badge/GeoPandas-Geospatial-139C5A?style=for-the-badge)
![Oracle](https://img.shields.io/badge/Oracle_Database-11g-F80000?style=for-the-badge&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Database-4479A1?style=for-the-badge&logo=databricks&logoColor=white)

<p>Projeto acadêmico de coleta, tratamento, validação e estruturação de dados de estações de recarga para veículos elétricos no Brasil.</p>

<p>📊 <strong>Dados finais:</strong> 71 eletropostos · 71 endereços · 81 carregadores</p>
<p>🗄️ <strong>Banco de dados:</strong> Oracle Database 11g</p>
<p>📐 <strong>Modelagem:</strong> <a href="https://jeffergs.github.io/electravia/">Modelagem física e dicionário de dados</a></p>

</div>

---

# 📑 Índice

<a id="indice"></a>

1. [📝 Sobre o projeto](#sobre-o-projeto)
2. [🎯 Objetivo](#objetivo)
3. [🚨 Contexto e escopo](#contexto)
4. [🔎 Fontes de dados](#fontes)
5. [💻 Tecnologias e ferramentas](#tecnologias)
6. [⚙️ Processo de tratamento dos dados](#processo)
7. [📊 Resultado final](#resultado)
8. [🗄️ Modelagem e banco de dados](#modelagem)
9. [📂 Estrutura do repositório](#estrutura)
10. [🚀 Como executar](#execucao)
11. [⚠️ Limitações e considerações](#limitacoes)
12. [🔐 Segurança e versionamento](#seguranca)

---

<a id="sobre-o-projeto"></a>
# 📝 Sobre o projeto

O **ElectraVia** é um projeto acadêmico de estruturação e tratamento de dados de estações de recarga para veículos elétricos. O trabalho reúne coleta de informações em fontes públicas, automação com Python, normalização e validação de dados, organização relacional e consultas SQL em Oracle Database 11g.

O projeto parte de uma base pública de estações de recarga e utiliza informações complementares do site Eletrospostos Brasil para preparar um conjunto de registros brasileiros. Os dados tratados são organizados em tabelas relacionais que compõem parte do modelo físico do ElectraVia.

⬆️ [Voltar ao índice](#indice)

---

<a id="objetivo"></a>
# 🎯 Objetivo

Preparar um conjunto consistente de dados de eletropostos brasileiros para utilização em um modelo relacional, contemplando:

- Coleta e associação de informações de estações de recarga;
- Extração e normalização de dados de endereço e características dos equipamentos;
- Validação geográfica de município e unidade federativa;
- Identificação, registro e revisão de inconsistências;
- Organização dos dados em arquivos CSV relacionais;
- Modelagem física, povoamento e elaboração de consultas SQL.

⬆️ [Voltar ao índice](#indice)

---

<a id="contexto"></a>
# 🚨 Contexto e escopo

O trabalho concentrou-se na preparação de dados de eletropostos localizados no Brasil. A base pública original foi convertida para Excel e filtrada manualmente para selecionar os registros brasileiros. Em seguida, os registros foram associados às páginas disponíveis no Eletrospostos Brasil e submetidos a processamento automatizado e revisão humana.

O escopo entregue contempla cinco tabelas relacionadas ao cadastro de eletropostos, endereços, carregadores e conectores. Portanto, o conjunto final não representa o povoamento integral de todas as entidades previstas no modelo físico.

⬆️ [Voltar ao índice](#indice)

---

<a id="fontes"></a>
# 🔎 Fontes de dados

- **[Base pública de estações de recarga](https://www.kaggle.com/datasets/nathanrocha/recarga-de-veculos-eltricos-brasil/code) (Kaggle):** conjunto inicial utilizado para identificar os registros. A conversão para Excel e a filtragem dos registros brasileiros foram realizadas manualmente.
- **[Eletrospostos Brasil](https://eletrospostosbrasil.com.br/):** fonte principal consultada para obter informações específicas das estações, por meio do sitemap e das páginas individuais.
- **[Geoapify](https://www.geoapify.com/):** fonte auxiliar para consultas geográficas e complementação de informações de endereço, como CEP, quando necessário.
- **[IBGE — Malha Municipal 2025](https://www.ibge.gov.br/geociencias/organizacao-do-territorio/malhas-territoriais/15774-malhas.html):** referência geográfica utilizada na validação espacial de município e unidade federativa.

A malha municipal é disponibilizada pelo IBGE em arquivos Shapefile. Devido ao tamanho dos arquivos, eles não estão armazenados diretamente neste repositório.

Baixe a malha de municípios do Brasil. Após o download, extraia todos os arquivos para data/reference/malha_ibge_2025/. Mantenha juntos os componentes do Shapefile, incluindo s `.shp`, `.shx`, `.dbf`, `.prj` e demais arquivos auxiliares.

⬆️ [Voltar ao índice](#indice)

---

<a id="tecnologias"></a>
# 💻 Tecnologias e ferramentas

## Processamento e dados

- **Python:** automação da extração, processamento, normalização e validação dos dados.
- **Requests:** requisições HTTP às páginas e ao sitemap.
- **BeautifulSoup:** leitura e extração de informações do HTML.
- **JSON-LD:** extração de dados estruturados publicados nas páginas.
- **GeoPandas e Shapely:** validação espacial das coordenadas em relação aos limites municipais.
- **Geoapify:** consulta geográfica auxiliar, utilizada quando necessário para complementar informações como CEP.
- **Excel:** preparação inicial da base, revisão manual e organização das tabelas.
- **CSV:** armazenamento dos cinco conjuntos finais de dados.

## Banco de dados

- **Oracle SQL Developer Data Modeler:** elaboração do modelo físico e geração do DDL.
- **Oracle Database 11g / SQL Developer:** criação da estrutura, povoamento e execução das consultas SQL.

## Apoio ao desenvolvimento

- **IA generativa:** apoio na elaboração dos comandos de inserção SQL a partir dos CSVs. Os comandos gerados foram conferidos antes da execução.

⬆️ [Voltar ao índice](#indice)

---

<a id="processo"></a>
# ⚙️ Processo de tratamento dos dados

O fluxo de trabalho foi organizado em etapas automatizadas e manuais. Essa distinção é importante: os arquivos finais não são produzidos integralmente pelos scripts, pois dependem também de revisão humana e preparação complementar.

## 1. Preparação da base inicial

A [base pública original](https://www.kaggle.com/datasets/nathanrocha/recarga-de-veculos-eltricos-brasil/code)  foi obtida no Kaggle. Entre os arquivos disponibilizados, foi selecionado o `charging_stations_2025_world.csv` para utilização neste projeto.

O arquivo foi importado para o Excel por meio do recurso **Dados → De Texto/CSV**. Durante a importação, foi selecionado o arquivo de origem e definido o ponto e vírgula (`;`) como delimitador. Em seguida, a planilha foi salva no formato `.xlsx` e renomeada para `estações de carregamento br - 2025.xlsx`.

Por fim, os registros foram filtrados manualmente, mantendo-se apenas os eletropostos localizados no Brasil.


## 2. Extração e processamento automatizado

O script `extrair_dados_eletroposto.py` coordena o primeiro fluxo de processamento:

- Leitura dos registros da planilha de entrada;
- Obtenção das URLs disponíveis no sitemap do Eletropostos Brasil;
- Associação dos identificadores da base às páginas encontradas;
- Extração de informações das páginas, incluindo dados estruturados em JSON-LD e informações de conectores;
- Normalização de endereços, CEP, UF, padrões de conectores, corrente e potência;
- Consulta auxiliar ao Geoapify quando necessária;
- Validação geográfica com a malha municipal do IBGE;
- Identificação e registro de inconsistências;
- Deduplicação de endereços;
- Montagem das tabelas de saída e validações de integridade;
- Exportação da planilha processada.

A planilha gerada é salva em:

```text
data/processed/estações de carregamento br - 2025_PROCESSADO.xlsx
```

O processamento também utiliza o diretório `logs/` para registrar informações de execução.

## 3. Filtragem automatizada

O script `criar_planilha_eletropostos_validos.py` lê a planilha processada e seleciona os eletropostos que não possuem registros associados na aba `INCONSISTENCIAS`. Em seguida, mantém os registros relacionados de endereços, carregadores, conectores e associações.

A saída é salva em:

```text
data/processed/estações de carregamento br - 2025_PROCESSADO_SEM_INCONSISTENCIAS.xlsx
```

Essa planilha é uma saída intermediária do processo e ainda está sujeita à revisão humana.

## 4. Revisão e preparação manual

Após a filtragem automatizada, foi realizada uma revisão manual para:

- Conferir os registros selecionados;
- Corrigir informações de endereço;
- Identificar e resolver inconsistências remanescentes;
- Separar as cinco abas relacionais em planilhas individuais;
- Exportar cada planilha para CSV.

Os cinco arquivos CSV finais são armazenados em `data/result/` e constituem a referência utilizada na preparação do DML.

## 5. Preparação e carga SQL

Com os CSVs finais, foram preparados os comandos de inserção e as consultas SQL. A estrutura do banco é criada pelo DDL e os registros são inseridos por meio do DML.

> **Importante:** os arquivos em `data/result/` representam o resultado final após o processamento em Python e a revisão manual. A revisão, a separação das cinco planilhas e a exportação para CSV são etapas manuais complementares, não executadas integralmente pelos scripts.

⬆️ [Voltar ao índice](#indice)

---

<a id="resultado"></a>
# 📊 Resultado final

Os arquivos finais representam cinco tabelas relacionais:

| Arquivo | Conteúdo | Registros |
|---|---|---:|
| `T_ELV_ELETROPOSTO.csv` | Estações de recarga | 71 |
| `T_ELV_ENDERECO.csv` | Endereços das estações | 71 |
| `T_ELV_CARREGADOR.csv` | Carregadores associados às estações | 81 |
| `T_ELV_CONECTOR.csv` | Tipos de conectores | 4 |
| `T_ELV_CARREGADOR_CONECTOR.csv` | Associação entre carregadores e conectores, com potência e quantidade | 81 |

<sub>Os quantitativos correspondem às linhas de dados presentes nos CSVs deste repositório, sem contar os cabeçalhos.</sub>

## Atributos simulados

Alguns atributos operacionais não estavam disponíveis nas fontes consultadas e foram simulados para permitir a composição dos registros do modelo, como:

- Método de desbloqueio;
- Taxa de ociosidade;
- Tolerância de ociosidade;
- Status do carregador.

Esses valores são **dados fictícios para fins acadêmicos** e não devem ser interpretados como informações operacionais reais das estações.

⬆️ [Voltar ao índice](#indice)

---

<a id="modelagem"></a>
# 🗄️ Modelagem e banco de dados

O modelo físico do ElectraVia foi desenvolvido no **Oracle SQL Developer Data Modeler** e representa a estrutura do banco de dados, incluindo tabelas, atributos, relacionamentos, chaves e restrições de integridade.

## Modelagem física e dicionário de dados

O dicionário de dados complementa a representação gráfica (modelagem física), apresentando a documentação dos elementos que compõem o modelo, incluindo:

- Descrição e finalidade de cada tabela;
- Nome e descrição dos atributos;
- Tipos de dados e obrigatoriedade dos campos;
- Chaves primárias e estrangeiras;
- Índices e restrições de integridade.

📘 **Documentação:** [Consultar modelagem física e dicionário de dados (HTML)](https://jeffergs.github.io/electravia/)

Os arquivos originais do projeto, incluindo a estrutura editável desenvolvida no Oracle SQL Developer Data Modeler, estão disponíveis em `docs/modelagem-fisica/projeto-data-modeler/`.

## Scripts SQL

| Arquivo | Finalidade |
|---|---|
| `database/electravia_ddl.sql` | Criação da estrutura física do banco de dados |
| `database/electravia_dml.sql` | Inserção dos dados e consultas SQL |

O DML contém consultas para:

1. Listar eletropostos com endereço completo, município e UF;
2. Contar eletropostos por estado;
3. Contar carregadores por eletroposto;
4. Agrupar conectores por padrão e tipo de corrente;
5. Identificar carregadores com potência igual ou superior a 50 kW;
6. Calcular a taxa média de ociosidade por método de desbloqueio;
7. Listar eletropostos com tolerância de ociosidade de até dois minutos;
8. Identificar a maior potência disponível em cada eletroposto.

> **Atenção:** o DDL contém comandos `DROP TABLE ... CASCADE CONSTRAINTS`. Esses comandos removem tabelas existentes e seus dados. Execute o script somente em um esquema de desenvolvimento ou ambiente que possa ser recriado, nunca em uma base com dados que precisem ser preservados.

⬆️ [Voltar ao índice](#indice)

---

<a id="estrutura"></a>
# 📂 Estrutura do repositório

```text
ElectraVia/
├── README.md
├── .env.example
├── .gitignore
│
├── docs/
│   ├── css/
│   ├── img/
│   ├── js/
│   └── modelagem-fisica/
│       ├── modelagem-fisica.png
│       ├── modelagem-fisica.dmd
│       ├── script_electravia.ddl
│       └── projeto-data-modeler/
│           └── [arquivos originais do projeto]
│   ├── AllTablesDetails_1_toc.html
│   ├── AllTablesDetails_1.html
│   └── index.html
│
├── data/
│   ├── raw/
│   │   └── estações de carregamento br - 2025.xlsx
│   ├── processed/
│   │   ├── estações de carregamento br - 2025_PROCESSADO.xlsx
│   │   └── estações de carregamento br - 2025_PROCESSADO_SEM_INCONSISTENCIAS.xlsx
│   ├── reference/
│   │   └── malha_ibge_2025/
│   │       └── (arquivos obtidos no site do IBGE porque excedem o espaço permitido em repositório do GitHub)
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

## Organização dos módulos Python

| Diretório | Responsabilidade |
|---|---|
| `config/` | Caminhos, parâmetros, variáveis de ambiente e definição das colunas |
| `services/` | Comunicação HTTP, sitemap, extração das páginas, geocodificação e validação geográfica |
| `processors/` | Normalização, validação, filtragem, montagem das tabelas e regras de negócio |
| `repositories/` | Leitura e exportação de planilhas Excel |
| `scripts/` | Pontos de entrada que coordenam a execução dos fluxos |

⬆️ [Voltar ao índice](#indice)

---

<a id="execucao"></a>
# 🚀 Como executar

## Pré-requisitos

- Windows;
- Python instalado;
- Microsoft Excel instalado para o primeiro fluxo, que utiliza automação do Excel via `pywin32`;
- Chave de API do Geoapify;
- Acesso à internet;
- Planilha de entrada e arquivos da malha municipal do IBGE posicionados nas pastas indicadas.

## 1. Clonar o repositório

```powershell
git clone <URL_DO_REPOSITORIO>
cd ElectraVia
```

## 2. Obter os dados de referência do IBGE

A malha municipal não está incluída no repositório devido ao tamanho dos arquivos.

1. Acesse a página oficial de [Malhas Territoriais do IBGE](https://www.ibge.gov.br/geociencias/organizacao-do-territorio/malhas-territoriais/15774-malhas.html).
2. Faça o download da malha de municípios do Brasil.
3. Extraia os arquivos para o seguinte diretório:

```text
data/reference/malha_ibge_2025/
```

4. Verifique se o arquivo `BR_Municipios_2025.shp` e seus arquivos complementares estão presentes no diretório.

**Importante:** mantenha todos os componentes do Shapefile juntos para permitir a leitura e a validação geográfica pelo GeoPandas.

## 3. Configurar a chave de API

Na raiz do projeto, copie `.env.example` para um arquivo chamado `.env` e preencha a chave:

```env
GEOAPIFY_API_KEY=sua_chave_real
```

Não compartilhe nem versione o arquivo `.env`.

## 4. Criar e ativar o ambiente virtual

Execute os comandos a partir da raiz do repositório:

```powershell
py -m venv .venv
.venv\Scripts\Activate.ps1
```

## 5. Instalar as dependências

```powershell
python -m pip install --upgrade pip
pip install -r python/requirements.txt
```

## 6. Executar a extração e o processamento

```powershell
python python/scripts/extrair_dados_eletroposto.py
```

Esse comando gera a planilha processada em `data/processed/`.

## 7. Executar a filtragem automatizada

Depois que o primeiro script terminar:

```powershell
python python/scripts/criar_planilha_eletropostos_validos.py
```

Esse comando gera a planilha intermediária sem os eletropostos que possuem inconsistências registradas.

## 8. Realizar a revisão manual e preparar os CSVs

Revise a planilha gerada, faça as correções necessárias, separe as cinco tabelas em planilhas individuais e exporte-as para CSV. Salve os arquivos finais em `data/result/`.

Essa etapa manual é necessária para reproduzir o fluxo de preparação dos dados documentado neste projeto; ela não é executada automaticamente pelos dois scripts.

## 9. Executar os scripts SQL

No Oracle SQL Developer, conecte-se ao esquema de desenvolvimento e execute primeiro `database/electravia_ddl.sql`. Em seguida, execute `database/electravia_dml.sql` para inserir os registros e executar as consultas.

Confira o ambiente e os comandos destrutivos do DDL antes da execução.

⬆️ [Voltar ao índice](#indice)

---

<a id="limitacoes"></a>
# ⚠️ Limitações e considerações

Este é um projeto acadêmico. A coleta depende da disponibilidade e da estrutura das páginas da fonte externa; portanto, os resultados refletem as informações encontradas e tratadas durante a execução. A revisão humana foi utilizada como etapa complementar de controle de qualidade.

Além disso:

- A preparação inicial da base e a seleção dos registros brasileiros são etapas manuais;
- A filtragem automatizada não substitui a revisão humana;
- A preparação dos cinco CSVs finais depende de separação e exportação manual;
- Alguns atributos operacionais são simulados e não representam dados reais das estações;
- O conjunto final documentado contém dados de cinco tabelas e não corresponde ao povoamento integral de todas as entidades previstas no modelo físico.

⬆️ [Voltar ao índice](#indice)

---

<a id="seguranca"></a>
# 🔐 Segurança e versionamento

- Não publique `.env` nem chaves de API.
- O arquivo `.env.example` contém apenas o nome da variável necessária.
- Arquivos temporários, ambientes virtuais, logs e arquivos compilados Python não devem ser versionados.
- Os CSVs de `data/result/` são os dados finais utilizados no DML.
- Os dados simulados devem ser identificados como fictícios em qualquer análise ou apresentação.

⬆️ [Voltar ao índice](#indice)
