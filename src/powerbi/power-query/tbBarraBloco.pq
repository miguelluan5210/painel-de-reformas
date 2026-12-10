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
