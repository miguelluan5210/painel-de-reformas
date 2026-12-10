# src/ — código anonimizado

Aqui está o código do projeto, tirado direto dos arquivos que uso no trabalho. Troquei por valores genéricos tudo que identifica a empresa: endereços do SharePoint, servidores, bancos, nomes de tabelas, listas e views, e-mails, IDs de listas e conexões, códigos de sala, numeração dos fornos e nomes de fornecedores. A lógica está igual à original.

## Por onde começar

- `powerbi/medidas.dax`: as medidas de aquecimento (`RF Leituras na faixa`, `RF Leituras fora da faixa`) e de duração das reformas
- `powerbi/power-query/BI_Registros.pq`: a consulta que junta os registros de todas as etapas da reforma numa tabela só

## powerbi/

Medidas e colunas DAX e consultas Power Query.

- `colunas-e-tabelas-calculadas.dax`: colunas e tabelas calculadas do modelo
- `medidas.dax`: todas as medidas, separadas por tabela
- `power-query/`: uma consulta por tabela do modelo, com as fontes e os tratamentos

O código não roda sozinho: depende das listas, do banco e das conexões da empresa, que não estão aqui.
