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
    Dados_tbConcretoFundo = Table.Buffer(Table.SelectColumns(#"tbConcretoFundo", {"Id_Reforma", "ID", "Chamote", "Chamote_Lote", "Cimento", "Cimento_Lote"}, MissingField.UseNull)),
    Dados_tbSoleira = Table.Buffer(Table.SelectColumns(#"tbSoleira", {"Id_Reforma", "ID", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Semi_Isolante", "Tijolo_Semi_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "La_Rocha", "La_Rocha_Lote", "Argamassa", "Argamassa_Lote"}, MissingField.UseNull)),
    Dados_tbCabeceira = Table.Buffer(Table.SelectColumns(#"tbCabeceira", {"Id_Reforma", "ID", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua"}, MissingField.UseNull)),
    Dados_tbBlocos = Table.Buffer(Table.SelectColumns(#"tbBlocos", {"Id_Reforma", "ID", "BlocoFundo", "BlocoFundo_Lote", "Cama_Nivelamento", "Cama_Nivelamento_Lote", "Cimento_Isolante", "Cimento_Isolante_Lote"}, MissingField.UseNull)),
    Dados_tbRevestimentoLateral = Table.Buffer(Table.SelectColumns(#"tbRevestimentoLateral", {"Id_Reforma", "ID", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "Bloco_Lateral", "Bloco_Lateral_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua", "Carbeto_Silicio", "Carbeto_Silicio_Lote", "Carbeto_Silicio_Qtd_Saco", "Carbeto_Silicio_Qtd_Agua"}, MissingField.UseNull)),
    Dados_tbJuntas = Table.Buffer(Table.SelectColumns(#"tbJuntas", {"Id_Reforma", "ID", "Pasta_Catodica", "Pasta_Catodica_Lote"}, MissingField.UseNull)),
    Fonte = (
let
 Linhas = List.Combine({List.Combine(List.Transform(Table.ToRecords(Dados_tbConcretoFundo), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Concreto de Fundo", #"Material" = "Chamote", #"Marca" = Record.FieldOrDefault(r, "Chamote", null), #"Lote" = Record.FieldOrDefault(r, "Chamote_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Concreto de Fundo", #"Material" = "Cimento", #"Marca" = Record.FieldOrDefault(r, "Cimento", null), #"Lote" = Record.FieldOrDefault(r, "Cimento_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null]})),
List.Combine(List.Transform(Table.ToRecords(Dados_tbSoleira), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Soleira", #"Material" = "Tijolo isolante", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Isolante", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Isolante_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Soleira", #"Material" = "Tijolo semi isolante", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Semi_Isolante", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Semi_Isolante_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Soleira", #"Material" = "Tijolo refratário", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Refratario", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Refratario_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Soleira", #"Material" = "Lã de rocha", #"Marca" = Record.FieldOrDefault(r, "La_Rocha", null), #"Lote" = Record.FieldOrDefault(r, "La_Rocha_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Soleira", #"Material" = "Argamassa", #"Marca" = Record.FieldOrDefault(r, "Argamassa", null), #"Lote" = Record.FieldOrDefault(r, "Argamassa_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null]})),
List.Combine(List.Transform(Table.ToRecords(Dados_tbCabeceira), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Cabeceira", #"Material" = "Tijolo isolante", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Isolante", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Isolante_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Cabeceira", #"Material" = "Tijolo refratário", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Refratario", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Refratario_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Cabeceira", #"Material" = "Chamote", #"Marca" = Record.FieldOrDefault(r, "Chamote", null), #"Lote" = Record.FieldOrDefault(r, "Chamote_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Chamote_Qtd_Saco", null), #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Cabeceira", #"Material" = "Cimento", #"Marca" = Record.FieldOrDefault(r, "Cimento", null), #"Lote" = Record.FieldOrDefault(r, "Cimento_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Cimento_Qtd_Saco", null), #"Agua_L" = Record.FieldOrDefault(r, "Cimento_Qtd_Agua", null)],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Cabeceira", #"Material" = "Argamassa", #"Marca" = Record.FieldOrDefault(r, "Argamassa", null), #"Lote" = Record.FieldOrDefault(r, "Argamassa_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Argamassa_Qtd_Saco", null), #"Agua_L" = Record.FieldOrDefault(r, "Argamassa_Qtd_Agua", null)]})),
List.Combine(List.Transform(Table.ToRecords(Dados_tbBlocos), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Colocação de Blocos", #"Material" = "Bloco de fundo", #"Marca" = Record.FieldOrDefault(r, "BlocoFundo", null), #"Lote" = Record.FieldOrDefault(r, "BlocoFundo_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Colocação de Blocos", #"Material" = "Cama de nivelamento", #"Marca" = Record.FieldOrDefault(r, "Cama_Nivelamento", null), #"Lote" = Record.FieldOrDefault(r, "Cama_Nivelamento_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Colocação de Blocos", #"Material" = "Cimento isolante", #"Marca" = Record.FieldOrDefault(r, "Cimento_Isolante", null), #"Lote" = Record.FieldOrDefault(r, "Cimento_Isolante_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null]})),
List.Combine(List.Transform(Table.ToRecords(Dados_tbRevestimentoLateral), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Tijolo isolante", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Isolante", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Isolante_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Tijolo refratário", #"Marca" = Record.FieldOrDefault(r, "Tijolo_Refratario", null), #"Lote" = Record.FieldOrDefault(r, "Tijolo_Refratario_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Bloco lateral", #"Marca" = Record.FieldOrDefault(r, "Bloco_Lateral", null), #"Lote" = Record.FieldOrDefault(r, "Bloco_Lateral_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Chamote", #"Marca" = Record.FieldOrDefault(r, "Chamote", null), #"Lote" = Record.FieldOrDefault(r, "Chamote_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Chamote_Qtd_Saco", null), #"Agua_L" = null],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Cimento", #"Marca" = Record.FieldOrDefault(r, "Cimento", null), #"Lote" = Record.FieldOrDefault(r, "Cimento_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Cimento_Qtd_Saco", null), #"Agua_L" = Record.FieldOrDefault(r, "Cimento_Qtd_Agua", null)],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Argamassa", #"Marca" = Record.FieldOrDefault(r, "Argamassa", null), #"Lote" = Record.FieldOrDefault(r, "Argamassa_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Argamassa_Qtd_Saco", null), #"Agua_L" = Record.FieldOrDefault(r, "Argamassa_Qtd_Agua", null)],
[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Revestimento Lateral", #"Material" = "Carbeto de silício", #"Marca" = Record.FieldOrDefault(r, "Carbeto_Silicio", null), #"Lote" = Record.FieldOrDefault(r, "Carbeto_Silicio_Lote", null), #"Qtd_Sacos" = Record.FieldOrDefault(r, "Carbeto_Silicio_Qtd_Saco", null), #"Agua_L" = Record.FieldOrDefault(r, "Carbeto_Silicio_Qtd_Agua", null)]})),
List.Combine(List.Transform(Table.ToRecords(Dados_tbJuntas), (r) => {[#"Chave_Reforma" = if r[Id_Reforma] = null then null else Text.From(r[Id_Reforma], "en-US"), #"ID_Registro" = Record.FieldOrDefault(r, "ID", null), #"Etapa" = "Socagem Juntas", #"Material" = "Pasta catódica", #"Marca" = Record.FieldOrDefault(r, "Pasta_Catodica", null), #"Lote" = Record.FieldOrDefault(r, "Pasta_Catodica_Lote", null), #"Qtd_Sacos" = null, #"Agua_L" = null]}))}),
 Dados = Table.FromRecords(Linhas, {"Chave_Reforma","ID_Registro","Etapa","Material","Marca","Lote","Qtd_Sacos","Agua_L"}, MissingField.UseNull),
 Tipos = Table.TransformColumnTypes(Dados, {{"Chave_Reforma", type text}, {"ID_Registro", Int64.Type}, {"Etapa", type text}, {"Material", type text}, {"Marca", type text}, {"Lote", type text}, {"Qtd_Sacos", type number}, {"Agua_L", type number}})
in Tipos
    ),
    Renomeado = Table.RenameColumns(Fonte, {{"Chave_Reforma", "Id_Reforma"}}),
    Tipado = Table.TransformColumnTypes(Renomeado, {{"Id_Reforma", Int64.Type}})
in Tipado
)
