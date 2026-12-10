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
