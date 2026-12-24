# Painel de Reformas · Power BI

Relatório em **Power BI** pra acompanhar a reforma do revestimento dos fornos de uma planta industrial: o que está em cada baia, em que etapa cada reforma está, quanto tempo leva, como estão as medições de aquecimento e resfriamento, e quanto tempo o revestimento dura depois que o forno volta a operar.

> Versão de portfólio. Desenvolvi o **relatório**; o app de lançamentos que alimenta parte dos dados não é meu e não está aqui. Nomes, endereços e fontes de dados foram trocados ou removidos. Nas imagens, a marca foi borrada, os números são fictícios e o mapa de fornos foi embaralhado.

**In English:** Power BI report to track furnace lining rebuilds: what is in each bay, the stage and duration of each rebuild, heating and cooling measurements, the rebuild queue with a 12-month projection, and lining life by material. It brings the app's SharePoint lists, the SQL history and a planning spreadsheet into one model. I built the report; the entry app is not mine. Portfolio version: names, data sources and data were replaced or removed.

![Resumo](assets/screenshots/01-resumo.png)

## O desafio técnico

A primeira versão juntava num relatório só três fontes que nunca tinham conversado: as listas do app de lançamentos, o histórico em SQL e uma planilha com a programação. Só que ela cresceu até 63 páginas e ficou difícil de usar. O desafio dessa versão foi o contrário: **caber tudo em 12 telas**, sem perder nenhuma informação, e ainda responder o que a gerência precisa decidir.

Refiz as telas com desenhos em SVG escritos em DAX: um mapa com um quadradinho por forno, a cuba em corte que enche conforme a etapa, a linha da vida de cada forno. O clique é botão nativo do Power BI, então não uso nenhum visual de terceiros.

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

| Tela | Que pergunta responde |
|---|---|
| **Resumo** | Como a área está e o que precisa de decisão, do mais grave pro menos grave |
| **Fila de reforma** | Quantos fornos passaram da idade limite, onde a fila chega em 12 meses e quantas reformas por mês seguram ela |
| **Parados** | O que está parado agora, há quanto tempo, por quê e quanto se deixou de produzir |
| **Reformas** | Quantas foram feitas, por qual motivo e quantos dias cada forno ficou parado |
| **Vazamentos** | Onde, por que e em quais fornos vaza, e quais estão com ferro alto no metal |
| **Materiais** | Quanto dura cada material do revestimento |
| **Ficha do forno** | Tudo o que aconteceu com um forno, da partida até hoje |
| **Baias** | O que está em cada baia, em que etapa e o que dá pra fazer agora |
| **Ficha da cuba** | As medidas e os materiais de cada etapa, o aquecimento e o resfriamento |
| **Movimentações** | O caminho de cada cuba e o tempo por etapa |
| **Registros** | Todas as listas da base, pra consultar e baixar |
| **Conferência** | O que falta ou está errado na base e o que isso atrapalha |

### Fila de reforma

O botão escolhe quantas reformas por mês, e a projeção muda na hora.

![Fila de reforma](assets/screenshots/02-fila-de-reforma.png)

### Vazamentos

Os pontos da cuba aparecem na posição de verdade, vistos de cima.

![Vazamentos](assets/screenshots/03-vazamentos.png)

### Materiais

De cada 100 fornos com o material, quantos passam de cada idade. Só entra na conta quem já teve tempo de chegar lá.

![Materiais](assets/screenshots/04-materiais.png)

### Ficha do forno

![Ficha do forno](assets/screenshots/05-ficha-do-forno.png)

### Baias

![Baias](assets/screenshots/06-baias.png)

### Registros

![Registros](assets/screenshots/07-registros.png)

### Celular

Todas as páginas têm layout próprio de celular, com menu numa tela só dele.

![Telas no celular](assets/screenshots/08-celular.png)

## Arquitetura

```mermaid
flowchart LR
    APP[(Listas do app<br/>reforma atual)] --> PQ[Power Query]
    SQL[(SQL<br/>histórico de reformas,<br/>remendos, raspagens, anéis)] --> PQ
    XL[(Planilha de<br/>programação)] --> PQ
    PQ --> M[Modelo<br/>75 tabelas · 87 relacionamentos]
    M --> D[393 medidas DAX]
    D --> P[12 telas no menu<br/>PC e celular]
```

## Decisões técnicas

**1. De 63 páginas pra 12 telas.** O menu fica sempre no topo, em quatro grupos (gerência, fornos, cubas e consulta), e tudo está a um clique. O que era página virou aba, filtro ou ficha. No total são 18 páginas: as 12 do menu, as segundas abas, a ficha que abre por uma linha de Registros e o menu do celular.

**2. Histórico montado no DAX.** O histórico de lançamentos das etapas é uma tabela calculada que junta os registros das oito etapas da reforma, cada um com a data certa da sua origem. A consolidação de materiais transforma as colunas de cada material em linhas (com `GENERATE` + `UNION`), pra dar pra filtrar e comparar materiais num visual só.

**3. Duração com mediana e aviso.** A duração da reforma é o intervalo entre o primeiro registro e a conclusão registrada, não o tempo efetivo de execução, e o próprio relatório diz isso. Mostro média e mediana juntas e, ao lado, a quantidade de ciclos por baia, porque uma baia com poucos ciclos tem mediana pouco estável.

**4. Qualidade dos dados como indicador.** Várias medidas existem só pra apontar problema no lançamento: ciclos com datas inválidas, registros sem horário válido, leituras no mesmo instante, divergências de materiais, avisos de cadastro e o preenchimento dos campos por etapa.

**5. Leituras térmicas contra a faixa.** No aquecimento, cada leitura é comparada com o alvo e os limites da etapa, e o relatório mostra quantas ficaram dentro e fora da faixa e o percentual fora.

**6. Desenho em DAX.** Cada quadro é uma medida que devolve um SVG, com o texto, a cor e o ícone calculados. Por cima ficam botões nativos transparentes. Assim o visual é livre e continua sendo Power BI puro, sem visual de terceiros.

**7. Texto que sai do dado.** As decisões do Resumo e as ações das Baias não são fixas. A medida calcula, escolhe a frase e o ícone, e o alerta muda ou fica verde quando a situação melhora. Os limites (idade da fila, ferro alto, dias sem lançar) ficam numa tabela de parâmetros.

**8. Clique na linha abre a ficha.** Um desenho não filtra outra página. O botão de cada linha guarda a posição clicada num filtro escondido, e a ficha descobre qual forno ou cuba estava ali.

**9. Texto vazio dentro de lista.** `GENERATESERIES` não aceita limite vazio, e o motor pode calcular os dois lados de um `IF` dentro de um iterador. Todo limite que depende de texto termina com `+ 0`.

**10. Comparação de 12 meses.** As análises de reformas, vida no desligamento e dias parado comparam os últimos 12 meses com os 12 anteriores, com cor indicando se melhorou ou piorou. Os motivos de falha aparecem com percentual acumulado (Pareto).

**11. Vida do revestimento por material.** Um mesmo material aparecia escrito de vários jeitos, então uma tabela junta os nomes. A tela mostra média, mediana, menor e maior vida, e cada risco do gráfico é um forno.

**12. Consulta só com o que uso.** A consulta do status diário trazia mais de cem colunas. Agora traz as 6 que o modelo usa.

## Tecnologias

| Ferramenta | Como usei |
|---|---|
| **Power BI** | 12 telas no menu, layout de PC e celular, fichas por forno e por cuba |
| **Power Query** | Integração de listas do SharePoint, SQL e Excel |
| **DAX** | 393 medidas, desenhos em SVG, tabelas calculadas, projeção da fila, comparações de 12 meses, Pareto |

## Limitações conhecidas

- A duração é calculada pelos registros do app. Se alguém lança tarde, a duração aparece maior do que foi.
- O histórico do SQL e o app usam estruturas diferentes, então algumas análises só valem pra uma das fontes.
- O relatório depende de o app ter os campos preenchidos. Por isso existem as medidas de qualidade dos dados e a tela Conferência.
- A projeção da fila supõe que o ritmo e o perfil das reformas continuam parecidos com os do último ano.
- As salas, os componentes do revestimento e os assuntos do quadro de decisões são cadastrados no modelo. Um novo precisa ser incluído.

## Estrutura do repositório

```
├── README.md
├── src/                      código anonimizado (veja src/README.md)
│   └── powerbi/              medidas, desenhos e tabelas DAX e consultas Power Query
└── assets/screenshots/       telas do relatório (borradas)
```

O arquivo do Power BI não está aqui, porque pertence à empresa. O código em `src/` foi tirado dele, com conexões, endereços, e-mails e nomes trocados por valores genéricos.

## Autor

**Miguel Santos.** Estudante de Química Industrial e estagiário de Engenharia de Processos na indústria. Trabalho entre processo e dados, com Power BI, Power Platform e SQL.

Desenvolvi o relatório: modelo de dados, integração das fontes, medidas, navegação e as páginas de análise.

[LinkedIn](https://www.linkedin.com/in/miguellsantos) · [GitHub](https://github.com/miguelluan5210)
