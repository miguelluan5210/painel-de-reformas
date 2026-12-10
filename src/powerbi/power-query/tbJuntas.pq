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
