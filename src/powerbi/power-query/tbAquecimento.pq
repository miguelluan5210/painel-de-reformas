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
