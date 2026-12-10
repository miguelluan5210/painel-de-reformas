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
