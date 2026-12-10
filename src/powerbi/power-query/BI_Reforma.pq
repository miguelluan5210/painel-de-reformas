let
    #"tbAquecimento" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"7f0f77e4-b7b2-4a28-bb5f-86d330500d99" = Fonte{[Id="7f0f77e4-b7b2-4a28-bb5f-86d330500d99"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"7f0f77e4-b7b2-4a28-bb5f-86d330500d99",{"Título"}, MissingField.Ignore),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Colunas Removidas",{{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Baia", type text}, {"ID", Int64.Type}}),

    // Obtém o maior ID de cada Id_Reforma
    #"MaxID por Reforma" = Table.Group(
        #"Tipo Alterado",
        {"Id_Reforma"},
        {{"MaxID", each List.Max([ID]), Int64.Type}}
    ),

    // Relaciona de volta à tabela original
    #"Mesclado" = Table.NestedJoin(
        #"Tipo Alterado",
        {"Id_Reforma"},
        #"MaxID por Reforma",
        {"Id_Reforma"},
        "TabelaMax",
        JoinKind.LeftOuter
    ),

    #"Expandido" = Table.ExpandTableColumn(
        #"Mesclado",
        "TabelaMax",
        {"MaxID"},
        {"MaxID"}
    ),

    // Coluna calculada 0 ou 1
    #"Flag Ultimo Registro" = Table.AddColumn(
        #"Expandido",
        "Ultimo_ID",
        each if [ID] = [MaxID] then 1 else 0,
        Int64.Type
    ),

    #"Removido MaxID" = Table.RemoveColumns(#"Flag Ultimo Registro",{"MaxID"})
in
    #"Removido MaxID"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}, {"Baia_Aquec", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbBarraBloco" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"1fcf31ea-60b4-4472-adf8-d43c15b0c28b" = Fonte{[Id="1fcf31ea-60b4-4472-adf8-d43c15b0c28b"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"1fcf31ea-60b4-4472-adf8-d43c15b0c28b",{"Título"}, MissingField.Ignore),
    #"Tipo Alterado" = Table.TransformColumnTypes(
        #"Colunas Removidas",
        {
            {"Id_Reforma", Int64.Type},
            {"Id_BarraBloco", Int64.Type},
            {"ID", Int64.Type}
        }
    ),

    #"MaxID por Reforma" = Table.Group(
        #"Tipo Alterado",
        {"Id_Reforma"},
        {{"MaxID", each List.Max([ID]), Int64.Type}}
    ),

    #"Mesclado" = Table.NestedJoin(
        #"Tipo Alterado",
        {"Id_Reforma"},
        #"MaxID por Reforma",
        {"Id_Reforma"},
        "TabelaMax",
        JoinKind.LeftOuter
    ),

    #"Expandido" = Table.ExpandTableColumn(
        #"Mesclado",
        "TabelaMax",
        {"MaxID"},
        {"MaxID"}
    ),

    #"Ultimo ID" = Table.AddColumn(
        #"Expandido",
        "Ultimo_ID",
        each if [ID] = [MaxID] then 1 else 0,
        Int64.Type
    ),

    #"Colunas Removidas2" = Table.RemoveColumns(
        #"Ultimo ID",
        {"MaxID"}
    )
in
    #"Colunas Removidas2"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Id_BarraBloco", Int64.Type}}, "pt-BR")
in
    Chaves
    ),
    #"tbBlocos" = (
let
    Base = (
let
    Fonte = SharePoint.Tables(
        "https://empresa.sharepoint.com/sites/processos/",
        [Implementation="2.0", ViewMode="All"]
    ),
    #"923e89bb-787d-4439-b456-0baf5e9741f6" = Fonte{[Id="923e89bb-787d-4439-b456-0baf5e9741f6"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"923e89bb-787d-4439-b456-0baf5e9741f6",{"Título"}, MissingField.Ignore),

    #"Tipo Alterado" = Table.TransformColumnTypes(
        #"Colunas Removidas",
        {
            {"Id_Reforma", Int64.Type},
            {"ID", Int64.Type}
        }
    ),

    #"MaxID por Reforma" = Table.Group(
        #"Tipo Alterado",
        {"Id_Reforma"},
        {{"MaxID", each List.Max([ID]), Int64.Type}}
    ),

    #"Mesclado" = Table.NestedJoin(
        #"Tipo Alterado",
        {"Id_Reforma"},
        #"MaxID por Reforma",
        {"Id_Reforma"},
        "TabelaMax",
        JoinKind.LeftOuter
    ),

    #"Expandido" = Table.ExpandTableColumn(
        #"Mesclado",
        "TabelaMax",
        {"MaxID"},
        {"MaxID"}
    ),

    #"Ultimo ID" = Table.AddColumn(
        #"Expandido",
        "Ultimo_ID",
        each if [ID] = [MaxID] then 1 else 0,
        Int64.Type
    ),

    #"Colunas Removidas2" = Table.RemoveColumns(
        #"Ultimo ID",
        {"MaxID"}
    )
in
    #"Colunas Removidas2"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbCabeceira" = (
let
    Base = (
let
    Fonte = SharePoint.Tables(
        "https://empresa.sharepoint.com/sites/processos/",
        [Implementation="2.0", ViewMode="All"]
    ),
    #"969f1600-d575-4765-a800-a49a7c044a81" = Fonte{[Id="969f1600-d575-4765-a800-a49a7c044a81"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"969f1600-d575-4765-a800-a49a7c044a81",{"Título"}, MissingField.Ignore),

    #"Tipo Alterado" = Table.TransformColumnTypes(
        #"Colunas Removidas",
        {
            {"Id_Reforma", Int64.Type},
            {"ID", Int64.Type}
        }
    ),

    #"MaxID por Reforma" = Table.Group(
        #"Tipo Alterado",
        {"Id_Reforma"},
        {{"MaxID", each List.Max([ID]), Int64.Type}}
    ),

    #"Mesclado" = Table.NestedJoin(
        #"Tipo Alterado",
        {"Id_Reforma"},
        #"MaxID por Reforma",
        {"Id_Reforma"},
        "TabelaMax",
        JoinKind.LeftOuter
    ),

    #"Expandido" = Table.ExpandTableColumn(
        #"Mesclado",
        "TabelaMax",
        {"MaxID"},
        {"MaxID"}
    ),

    #"Ultimo ID" = Table.AddColumn(
        #"Expandido",
        "Ultimo_ID",
        each if [ID] = [MaxID] then 1 else 0,
        Int64.Type
    ),

    #"Colunas Removidas2" = Table.RemoveColumns(
        #"Ultimo ID",
        {"MaxID"}
    )
in
    #"Colunas Removidas2"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbChecklistInicial" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"9b467136-2968-4d10-9aa7-3b54375971cb" = Fonte{[Id="9b467136-2968-4d10-9aa7-3b54375971cb"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"9b467136-2968-4d10-9aa7-3b54375971cb",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}, {"Item", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbConcretoFundo" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"764e7bf4-0083-4cb4-85ef-fa346a25869d" = Fonte{[Id="764e7bf4-0083-4cb4-85ef-fa346a25869d"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"764e7bf4-0083-4cb4-85ef-fa346a25869d",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbConsolidado" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"3cb63c7a-e9c8-4d90-8f48-2d4e54a82a37" = Fonte{[Id="3cb63c7a-e9c8-4d90-8f48-2d4e54a82a37"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"3cb63c7a-e9c8-4d90-8f48-2d4e54a82a37",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}, {"Baia_Aquec", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbControleReforma" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"29de542c-da06-4b01-9935-7e7390c80b6d" = Fonte{[Id="29de542c-da06-4b01-9935-7e7390c80b6d"]}[Items],
    ComBaia = if Table.HasColumns(#"29de542c-da06-4b01-9935-7e7390c80b6d", "Baia") then #"29de542c-da06-4b01-9935-7e7390c80b6d" else Table.AddColumn(#"29de542c-da06-4b01-9935-7e7390c80b6d", "Baia", each [Título], type text),
    Tipos = Table.TransformColumnTypes(ComBaia, {{"Id_Reforma", Int64.Type}, {"Baia", type text}})
in
    Tipos
    ),
    BaiaNormalizada = Table.AddColumn(Base, "__Baia", each
        let B = Record.FieldOrDefault(_, "Baia", null),
            T = Record.FieldOrDefault(_, "Título", Record.FieldOrDefault(_, "Title", null))
        in if T <> null and Text.Trim(Text.From(T)) <> "" then T else B, type text),
    BaiaCorrigida = Table.RenameColumns(Table.RemoveColumns(BaiaNormalizada, {"Baia"}, MissingField.Ignore), {{"__Baia", "Baia"}}),
    Chaves = Table.TransformColumnTypes(BaiaCorrigida, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore),
    Percentual = (v as any) as nullable number =>
        let
            Texto = if v = null then "" else Text.Trim(Text.From(v, "en-US")),
            Limpo = Text.Trim(Text.Replace(Text.Replace(Texto, "%", ""), Character.FromNumber(160), "")),
            Numero = try (if Limpo = "" then null else
                if Text.Contains(Limpo, ",") then Number.FromText(Limpo, "pt-BR")
                else Number.FromText(Limpo, "en-US")) otherwise null
        in
            if Numero = null then null
            else if Numero < 0 or Numero > 100 then null
            else Numero / 100,
    ComProgresso = Table.AddColumn(Locais, "BI_ProgressoApp", each Percentual([Progresso]), type number),
    Validacao = Table.AddColumn(ComProgresso, "BI_ProgressoAppInvalido", each
        [Progresso] <> null and Text.Trim(Text.From([Progresso])) <> "" and [BI_ProgressoApp] = null, type logical)
in
    Validacao
    ),
    #"tbJuntas" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"6726889b-7167-4eb5-b8b4-31b54025d990" = Fonte{[Id="6726889b-7167-4eb5-b8b4-31b54025d990"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"6726889b-7167-4eb5-b8b4-31b54025d990",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbRevestimentoLateral" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"6f56c317-5df8-49a2-ad63-599d18b7a808" = Fonte{[Id="6f56c317-5df8-49a2-ad63-599d18b7a808"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"6f56c317-5df8-49a2-ad63-599d18b7a808",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbSocagem" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"fb05f2b9-29ac-4452-be59-687c4dabfea5" = Fonte{[Id="fb05f2b9-29ac-4452-be59-687c4dabfea5"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"fb05f2b9-29ac-4452-be59-687c4dabfea5",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    ),
    #"tbSoleira" = (
let
    Base = (
let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/processos/", [Implementation="2.0", ViewMode="All"]),
    #"4a0fbee1-51c5-4fb7-902d-f729e88d2453" = Fonte{[Id="4a0fbee1-51c5-4fb7-902d-f729e88d2453"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"4a0fbee1-51c5-4fb7-902d-f729e88d2453",{"Título"}, MissingField.Ignore)
in
    #"Colunas Removidas"
    ),
    Chaves = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"Tag_Bacia", Int64.Type}, {"Forno", Int64.Type}}, "pt-BR"),
    Locais = Table.TransformColumns(Chaves, {{"Baia", each if _ = null then null else Text.Upper(Text.Trim(Text.From(_))), type text}}, null, MissingField.Ignore)
in
    Locais
    )
in
(
let
    // Avalia somente as colunas utilizadas antes de combinar as consultas.
    // As funções abaixo recebem tabelas locais, sem consultas tardias à origem.
    Dados_tbControleReforma = Table.Buffer(
        Table.SelectColumns(#"tbControleReforma", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbConsolidado = Table.Buffer(
        Table.SelectColumns(#"tbConsolidado", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbChecklistInicial = Table.Buffer(
        Table.SelectColumns(#"tbChecklistInicial", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbConcretoFundo = Table.Buffer(
        Table.SelectColumns(#"tbConcretoFundo", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbSoleira = Table.Buffer(
        Table.SelectColumns(#"tbSoleira", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbCabeceira = Table.Buffer(
        Table.SelectColumns(#"tbCabeceira", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbBlocos = Table.Buffer(
        Table.SelectColumns(#"tbBlocos", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbRevestimentoLateral = Table.Buffer(
        Table.SelectColumns(#"tbRevestimentoLateral", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbJuntas = Table.Buffer(
        Table.SelectColumns(#"tbJuntas", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbSocagem = Table.Buffer(
        Table.SelectColumns(#"tbSocagem", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbAquecimento = Table.Buffer(
        Table.SelectColumns(#"tbAquecimento", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbBarraBloco = Table.Buffer(
        Table.SelectColumns(#"tbBarraBloco", {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),

    Preparar = (Tabela as table, Prioridade as number) as table =>
        Table.AddColumn(
            Table.SelectColumns(
                Tabela,
                {"Id_Reforma", "Baia", "Tag_Bacia", "Forno", "ID", "Baia_Aquec", "Finalizado"},
                MissingField.UseNull
            ),
            "Prioridade",
            each Prioridade,
            Int64.Type
        ),

    Base = Table.Combine({
        Preparar(Dados_tbControleReforma, 0),
        Preparar(Dados_tbConsolidado, 1),
        Preparar(Dados_tbChecklistInicial, 2),
        Preparar(Dados_tbConcretoFundo, 3),
        Preparar(Dados_tbSoleira, 4),
        Preparar(Dados_tbCabeceira, 5),
        Preparar(Dados_tbBlocos, 6),
        Preparar(Dados_tbRevestimentoLateral, 7),
        Preparar(Dados_tbJuntas, 8),
        Preparar(Dados_tbSocagem, 9),
        Preparar(Dados_tbAquecimento, 10),
        Preparar(Dados_tbBarraBloco, 11)
    }),

    Validos = Table.SelectRows(
        Base,
        each [Id_Reforma] <> null
            and ([Prioridade] <> 0 or [Tag_Bacia] <> null)
    ),

    Chaves = Table.TransformColumnTypes(
        Validos,
        {{"Id_Reforma", Int64.Type}}
    ),

    Resumir = (Linhas as table) as record =>
        let
            Ordenadas = Table.Sort(
                Linhas,
                {{"Prioridade", Order.Ascending}, {"ID", Order.Descending}}
            ),

            PrimeiroValor = (Campo as text) as nullable text =>
                let
                    Valores = List.RemoveNulls(Table.Column(Ordenadas, Campo))
                in
                    if List.IsEmpty(Valores) then null
                    else Text.From(Valores{0}, "en-US"),

            EmControle = List.Contains(Linhas[Prioridade], 0),

            Consolidado = Table.SelectRows(
                Linhas,
                each [Prioridade] = 1
            ),

            AquecimentoAtivo = Table.SelectRows(
                Consolidado,
                each [Finalizado] = 0
                    and [Tag_Bacia] <> null
                    and [Baia_Aquec] <> null
            ),

            BaiasAtivas = List.Distinct(
                AquecimentoAtivo[Baia_Aquec]
            ),

            Etapas = List.Distinct(
                List.Select(
                    Linhas[Prioridade],
                    each _ >= 2 and _ <= 9
                )
            ),

            Situacao =
                if EmControle then
                    "Em revestimento"
                else if List.NonNullCount(Consolidado[Forno]) > 0 then
                    "Forno informado"
                else if List.NonNullCount(Consolidado[Baia_Aquec]) > 0 then
                    "Encaminhado ao aquecimento"
                else
                    "Histórico sem transferência registrada"
        in
            [
                Baia = PrimeiroValor("Baia"),
                Tag_Bacia = PrimeiroValor("Tag_Bacia"),
                Forno = PrimeiroValor("Forno"),

                No_controle_atual =
                    if EmControle then "Sim" else "Não",

                Situacao_ciclo = Situacao,

                Etapas_Registradas = List.Count(Etapas),

                Baia_Aquec_Atual =
                    if List.Count(BaiasAtivas) = 1
                    then Text.From(BaiasAtivas{0}, "en-US")
                    else null
            ],

    Agrupado = Table.Group(
        Chaves,
        {"Id_Reforma"},
        {{"Dados", each Resumir(_), type record}}
    ),

    Expandido = Table.ExpandRecordColumn(
        Agrupado,
        "Dados",
        {
            "Baia",
            "Tag_Bacia",
            "Forno",
            "No_controle_atual",
            "Situacao_ciclo",
            "Etapas_Registradas",
            "Baia_Aquec_Atual"
        }
    ),

    TiposFinais = Table.TransformColumnTypes(
        Expandido,
        {
            {"Id_Reforma", Int64.Type},
            {"Baia", type text},
            {"Tag_Bacia", type text},
            {"Forno", type text},
            {"No_controle_atual", type text},
            {"Situacao_ciclo", type text},
            {"Etapas_Registradas", Int64.Type},
            {"Baia_Aquec_Atual", type text}
        }
    )
in
    TiposFinais
)
