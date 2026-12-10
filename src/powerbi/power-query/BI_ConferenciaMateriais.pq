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
    Dados_tbBlocos = Table.Buffer(Table.SelectColumns(tbBlocos, {"Id_Reforma","ID","Criado","BlocoFundo","Cimento_Isolante"}, MissingField.UseNull)),
    Dados_tbConcretoFundo = Table.Buffer(Table.SelectColumns(tbConcretoFundo, {"Id_Reforma","ID","Criado","Chamote","Cimento"}, MissingField.UseNull)),
    Dados_tbJuntas = Table.Buffer(Table.SelectColumns(tbJuntas, {"Id_Reforma","ID","Criado","Pasta_Catodica"}, MissingField.UseNull)),
    Dados_tbRevestimentoLateral = Table.Buffer(Table.SelectColumns(tbRevestimentoLateral, {"Id_Reforma","ID","Criado","Bloco_Lateral","Carbeto_Silicio","Cimento","Tijolo_Refratario"}, MissingField.UseNull)),
    Dados_tbSoleira = Table.Buffer(Table.SelectColumns(tbSoleira, {"Id_Reforma","ID","Criado","La_Rocha","Tijolo_Isolante","Tijolo_Semi_Isolante"}, MissingField.UseNull)),

    Texto = (v as any) as nullable text => if v = null then null else Text.From(v, "pt-BR"),
    Linha = (r as record, material as text, destino as text, fonte as table, campo as text, origem as text) as record =>
        let
            K = Record.FieldOrDefault(r,"Id_Reforma",null),
            DataConsolidado = Record.FieldOrDefault(r,"Criado",null),
            Candidatos = if K = null or DataConsolidado = null then Table.FirstN(fonte,0) else
                Table.SelectRows(fonte, each [Id_Reforma] = K and Record.FieldOrDefault(_,"Criado",null) <> null and Record.Field(_,"Criado") <= DataConsolidado),
            Ordenados = Table.Sort(Candidatos, {{"ID",Order.Descending}}),
            Referencia = if Table.IsEmpty(Ordenados) then null else Texto(Record.FieldOrDefault(Ordenados{0},campo,null)),
            Registrado = Texto(Record.FieldOrDefault(r,destino,null)),
            Estado = if Referencia = null or Text.Trim(Referencia) = "" then "Sem referência temporal"
                else if Registrado = null or Text.Trim(Registrado) = "" then "Consolidado não informado"
                else if Text.Upper(Text.Trim(Registrado)) = Text.Upper(Text.Trim(Referencia)) then "Coincide"
                else "Divergência"
        in [Id_Reforma=K, ID_Consolidado=Record.FieldOrDefault(r,"ID",null), Data_Consolidado=DataConsolidado,
            Material=material, Valor_Registrado=Registrado, Referencia_da_Etapa=Referencia, Origem_Referencia=origem, Conferencia=Estado],
    Registros = List.Combine(List.Transform(Table.ToRecords(tbConsolidado),(r)=>{Linha(r,"Tijolo isolante","Tijolo_Isolante",Dados_tbSoleira,"Tijolo_Isolante","tbSoleira.Tijolo_Isolante"),
Linha(r,"Tijolo semi-isolante","Tijolo_Semi_Isolante",Dados_tbSoleira,"Tijolo_Semi_Isolante","tbSoleira.Tijolo_Semi_Isolante"),
Linha(r,"Tijolo refratário","Tijolo_Refratario",Dados_tbRevestimentoLateral,"Tijolo_Refratario","tbRevestimentoLateral.Tijolo_Refratario"),
Linha(r,"Bloco de fundo","Bloco_Fundo",Dados_tbBlocos,"BlocoFundo","tbBlocos.BlocoFundo"),
Linha(r,"Cimento de assentamento","Cimento_Assentamento",Dados_tbRevestimentoLateral,"Cimento","tbRevestimentoLateral.Cimento"),
Linha(r,"Cimento isolante","Cimento_Isolante",Dados_tbBlocos,"Cimento_Isolante","tbBlocos.Cimento_Isolante"),
Linha(r,"Cimento aluminoso","Cimento_Aluminoso",Dados_tbConcretoFundo,"Cimento","tbConcretoFundo.Cimento"),
Linha(r,"Bloco lateral","Bloco_Lateral",Dados_tbRevestimentoLateral,"Bloco_Lateral","tbRevestimentoLateral.Bloco_Lateral"),
Linha(r,"Concreto do bloco","Concreto_Bloco",Dados_tbRevestimentoLateral,"Carbeto_Silicio","tbRevestimentoLateral.Carbeto_Silicio"),
Linha(r,"Chamote","Chamote",Dados_tbConcretoFundo,"Chamote","tbConcretoFundo.Chamote"),
Linha(r,"Lã de rocha","La_Rocha",Dados_tbSoleira,"La_Rocha","tbSoleira.La_Rocha"),
Linha(r,"Pasta catódica","Pasta_Catodica",Dados_tbJuntas,"Pasta_Catodica","tbJuntas.Pasta_Catodica")})),
    Base = Table.FromRecords(Registros,{"Id_Reforma","ID_Consolidado","Data_Consolidado","Material","Valor_Registrado","Referencia_da_Etapa","Origem_Referencia","Conferencia"},MissingField.UseNull),
    Tipos = Table.TransformColumnTypes(Base,{{"Id_Reforma",Int64.Type},{"ID_Consolidado",Int64.Type},{"Data_Consolidado",type datetime},{"Material",type text},{"Valor_Registrado",type text},{"Referencia_da_Etapa",type text},{"Origem_Referencia",type text},{"Conferencia",type text}},"pt-BR")
in Tipos
)
