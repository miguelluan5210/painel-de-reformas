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
