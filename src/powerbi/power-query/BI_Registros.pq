let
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
    Dados_tbChecklistInicial = Table.Buffer(
        Table.SelectColumns(#"tbChecklistInicial", {"Id_Reforma", "ID", "Criado", "Dt", "Turno", "Observ"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbConcretoFundo = Table.Buffer(
        Table.SelectColumns(#"tbConcretoFundo", {"Id_Reforma", "ID", "Dt", "Turno", "Observ", "Mistura", "Qtd_Agua"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbSoleira = Table.Buffer(
        Table.SelectColumns(#"tbSoleira", {"Id_Reforma", "ID", "Dt", "Turno", "Observ", "Qtd_Agua", "Qtd_Saco"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbCabeceira = Table.Buffer(
        Table.SelectColumns(#"tbCabeceira", {"Id_Reforma", "ID", "Dt", "Turno", "Observ"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbBlocos = Table.Buffer(
        Table.SelectColumns(#"tbBlocos", {"Id_Reforma", "ID", "Dt", "Turno", "Observ"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbRevestimentoLateral = Table.Buffer(
        Table.SelectColumns(#"tbRevestimentoLateral", {"Id_Reforma", "ID", "Dt", "Turno", "Observ", "Tipo_Montagem"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbJuntas = Table.Buffer(
        Table.SelectColumns(#"tbJuntas", {"Id_Reforma", "ID", "Dt", "Turno", "Observ"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),
    Dados_tbSocagem = Table.Buffer(
        Table.SelectColumns(#"tbSocagem", {"Id_Reforma", "ID", "Dt", "Turno", "Observ"}, MissingField.Ignore),
        [BufferMode = BufferMode.Eager]
    ),

    PrepararEtapa = (
        Tabela as table,
        NomeEtapa as text,
        CamposExtras as list
    ) as table =>
        let
            Campos =
                {"Id_Reforma", "ID", "Dt", "Turno", "Observ"}
                    & CamposExtras,

            Selecionadas =
                if not Table.HasColumns(Tabela, "Id_Reforma") then
                    error Error.Record(
                        "Coluna ausente",
                        "A origem da etapa precisa conter Id_Reforma.",
                        [Etapa = NomeEtapa]
                    )
                else
                    Table.SelectColumns(
                        Tabela,
                        Campos,
                        MissingField.UseNull
                    ),

            Renomeadas = Table.RenameColumns(
                Selecionadas,
                {
                    {"ID", "ID_Registro"},
                    {"Dt", "Data"},
                    {"Qtd_Saco", "Qtd_Sacos"},
                    {"Observ", "Observacoes"}
                },
                MissingField.Ignore
            ),

            ComEtapa = Table.AddColumn(
                Renomeadas,
                "Etapa",
                each NomeEtapa,
                type text
            )
        in
            ComEtapa,

    Fonte = Table.Combine(
        {
            PrepararEtapa(
                Table.RenameColumns(
                    Table.RemoveColumns(Dados_tbChecklistInicial, {"Dt"}, MissingField.Ignore),
                    {{"Criado", "Dt"}}, MissingField.Ignore
                ),
                "Checklist Inicial",
                {}
            ),
            PrepararEtapa(
                Dados_tbConcretoFundo,
                "Concreto de Fundo",
                {"Mistura", "Qtd_Agua"}
            ),
            PrepararEtapa(
                Dados_tbSoleira,
                "Soleira",
                {"Qtd_Agua", "Qtd_Saco"}
            ),
            PrepararEtapa(
                Dados_tbCabeceira,
                "Cabeceira",
                {}
            ),
            PrepararEtapa(
                Dados_tbBlocos,
                "Colocação de Blocos",
                {}
            ),
            PrepararEtapa(
                Dados_tbRevestimentoLateral,
                "Revestimento Lateral",
                {"Tipo_Montagem"}
            ),
            PrepararEtapa(
                Dados_tbJuntas,
                "Socagem Juntas",
                {}
            ),
            PrepararEtapa(
                Dados_tbSocagem,
                "Socagem Rampas",
                {}
            )
        },
        {
            "Id_Reforma",
            "ID_Registro",
            "Etapa",
            "Data",
            "Turno",
            "Mistura",
            "Tipo_Montagem",
            "Qtd_Agua",
            "Qtd_Sacos",
            "Observacoes"
        }
    ),

    ChaveTexto = Table.TransformColumns(
        Fonte,
        {
            {
                "Id_Reforma",
                each if _ = null then null else Text.From(_, "en-US"),
                type text
            }
        }
    ),

    Tipado = Table.TransformColumnTypes(
        ChaveTexto,
        {
            {"Id_Reforma", Int64.Type},
            {"ID_Registro", Int64.Type},
            {"Etapa", type text},
            {"Data", type datetime},
            {"Turno", type text},
            {"Mistura", type text},
            {"Tipo_Montagem", type text},
            {"Qtd_Agua", type number},
            {"Qtd_Sacos", type number},
            {"Observacoes", type text}
        }
    )
in
    Tipado
)
