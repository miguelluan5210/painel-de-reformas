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
