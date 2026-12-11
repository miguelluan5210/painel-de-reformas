# Painel de Reformas · Power BI

Relatório em **Power BI** pra acompanhar a reforma do revestimento dos fornos de uma planta industrial: o que está em cada baia, em que etapa cada reforma está, quanto tempo leva, como estão as medições de aquecimento e resfriamento, e quanto tempo o revestimento dura depois que o forno volta a operar.

> Versão de portfólio. Desenvolvi o **relatório**; o app de lançamentos que alimenta parte dos dados não é meu e não está aqui. Nomes, endereços e fontes de dados foram trocados ou removidos. Nas imagens, a marca da empresa foi borrada.

**In English:** Power BI report to track furnace lining rebuilds: what is in each bay, the stage and duration of each rebuild, heating and cooling measurements, and lining life after restart. It brings the app's SharePoint lists, the SQL history and a planning spreadsheet into one model. I built the report; the entry app is not mine. Portfolio version: names, data sources and data were replaced or removed.

![Duração registrada](assets/screenshots/01-duracao-registrada.png)

## O desafio técnico

Juntar num relatório só três fontes que nunca tinham conversado: as listas do app de lançamentos (a reforma que está acontecendo agora), o histórico em SQL (reformas, remendos, raspagens e anéis de anos anteriores) e uma planilha com a programação de reformas. Além disso, o relatório cresceu até 63 páginas. Pra não virar uma lista de abas impossível de navegar, montei uma navegação própria com menu lateral e botões, como num app, e deixei as páginas de detalhe ocultas.

---

## Sumário

- [O problema](#o-problema)
- [O que o relatório mostra](#o-que-o-relatório-mostra)
- [Arquitetura](#arquitetura)
- [Decisões técnicas](#decisões-técnicas)
- [Tecnologias](#tecnologias)
- [Limitações conhecidas](#limitações-conhecidas)
- [Autor](#autor)

---

## O problema

A reforma de um forno passa por várias etapas: checklist inicial, concreto de fundo, soleira, cabeceira, colocação de blocos, revestimento lateral, socagem de juntas e rampas, aquecimento e transporte. Os registros de cada etapa estavam no app, mas não existia uma visão que respondesse:

- o que está em cada baia agora e em que etapa?
- quanto tempo uma reforma leva, do primeiro registro à conclusão?
- as leituras de temperatura do aquecimento ficaram na faixa?
- quanto tempo o revestimento dura depois de ligado, por material?
- a programação de reformas do ano está sendo cumprida?

## O que o relatório mostra

| Seção | Conteúdo |
|---|---|
| **Visão Geral** | Reformas em revestimento e em aquecimento, baias ocupadas e livres, reformas iniciadas e finalizadas no período |
| **Gráficos do Processo** | Volume e etapas, duração registrada, medições, fornos e programação, saúde dos fornos e tempo de reforma |
| **Preparação de Cubas** | Uma página por etapa, com o andamento por baia, os materiais e os registros |
| **Acompanhamento dos Fornos** | Resumo do processo, forno a forno, materiais dos fornos ligados e desligados, registros de reforma, remendo, raspagem e anel, e o histórico consolidado |

![Baias de revestimento](assets/screenshots/02-baias.png)

## Arquitetura

```mermaid
flowchart LR
    APP[(Listas do app<br/>reforma atual)] --> PQ[Power Query]
    SQL[(SQL<br/>histórico de reformas,<br/>remendos, raspagens, anéis)] --> PQ
    XL[(Planilha de<br/>programação)] --> PQ
    PQ --> M[Modelo<br/>44 tabelas · 70 relacionamentos]
    M --> D[~160 medidas DAX]
    D --> P[63 páginas<br/>com navegação própria]
```

## Decisões técnicas

**1. Navegação como app.** Com 63 páginas, a barra de abas do Power BI não funciona. As páginas ficam ocultas, e a navegação é feita por um menu lateral e por botões em cada página, separados por seção (Visão Geral, Gráficos do Processo, Preparação de Cubas, Acompanhamento dos Fornos).

**2. Histórico montado no DAX.** O histórico de lançamentos das etapas é uma tabela calculada que junta os registros das oito etapas da reforma, cada um com a data certa da sua origem. A consolidação de materiais transforma as colunas de cada material em linhas (com `GENERATE` + `UNION`), pra dar pra filtrar e comparar materiais num visual só.

**3. Duração com mediana e aviso.** A duração da reforma é o intervalo entre o primeiro registro e a conclusão registrada, não o tempo efetivo de execução, e o próprio relatório diz isso. Mostro média e mediana juntas e, ao lado, a quantidade de ciclos por baia, porque uma baia com poucos ciclos tem mediana pouco estável.

**4. Qualidade dos dados como indicador.** Várias medidas existem só pra apontar problema no lançamento: ciclos com datas inválidas, registros sem horário válido, leituras no mesmo instante, divergências de materiais, avisos de cadastro e o preenchimento dos campos por etapa.

**5. Leituras térmicas contra a faixa.** No aquecimento, cada leitura é comparada com o alvo e os limites da etapa, e o relatório mostra quantas ficaram dentro e fora da faixa e o percentual fora.

**6. Comparação de 12 meses.** As análises de reformas, vida no desligamento e dias parado comparam os últimos 12 meses com os 12 anteriores, com cor indicando se melhorou ou piorou. Os motivos de falha aparecem com percentual acumulado (Pareto).

**7. Vida do revestimento por material.** Pra fornos ligados e desligados, o relatório mostra média, mediana, mínimo e máximo da vida em dias, por material, com box plot pra mostrar a dispersão.

## Tecnologias

| Ferramenta | Como usei |
|---|---|
| **Power BI** | 63 páginas, navegação por botões, detalhe por forno, box plot |
| **Power Query** | Integração de listas do SharePoint, SQL e Excel |
| **DAX** | ~160 medidas, tabelas calculadas de histórico e consolidação, comparações de 12 meses, Pareto |

## Limitações conhecidas

- A duração é calculada pelos registros do app. Se alguém lança tarde, a duração aparece maior do que foi.
- O histórico do SQL e o app usam estruturas diferentes, então algumas análises só valem pra uma das fontes.
- O relatório depende de o app ter os campos preenchidos. Por isso existem as medidas de qualidade dos dados.

## Estrutura do repositório

```
├── README.md
├── src/                      código anonimizado (veja src/README.md)
│   └── powerbi/              medidas e colunas DAX e consultas Power Query
└── assets/screenshots/       telas do relatório (borradas)
```

O arquivo do Power BI não está aqui, porque pertence à empresa. O código em `src/` foi tirado dele, com conexões, endereços, e-mails e nomes trocados por valores genéricos.

## Autor

**Miguel Santos.** Estudante de Química Industrial e estagiário de Engenharia de Processos na indústria. Trabalho entre processo e dados, com Power BI, Power Platform e SQL.

Desenvolvi o relatório: modelo de dados, integração das fontes, medidas, navegação e as páginas de análise.

[LinkedIn](https://www.linkedin.com/in/miguellsantos) · [GitHub](https://github.com/miguelluan5210)
