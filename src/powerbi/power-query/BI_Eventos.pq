let
    #"tbAquecimento" = (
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
    ),
    #"tbBarraBloco" = (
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
    ),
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
    Texto = (v as any) as nullable text => if v = null then null else Text.From(v, "en-US"),
    Campo = (r as record, nome as nullable text) as any => if nome = null then null else Record.FieldOrDefault(r, nome, null),
    Eventos = (fonte as table, evento as text, campoData as nullable text, campoDestino as nullable text) as table =>
        Table.FromRecords(List.Transform(Table.ToRecords(Table.SelectRows(fonte, each [Id_Reforma] <> null)),
            (r) => [
                Id_Reforma = Int64.From(r[Id_Reforma]),
                ID_Origem = Texto(r[ID]),
                Evento = evento,
                Baia = Texto(Campo(r, "Baia")),
                Baia_Destino = Texto(Campo(r, campoDestino)),
                Data_Informada = Campo(r, campoData),
                Gravado_Em = if Campo(r, "Created") <> null then Campo(r, "Created") else Campo(r, "Criado"),
                Observacao = Texto(Campo(r, "Observ"))
            ]), {"Id_Reforma", "ID_Origem", "Evento", "Baia", "Baia_Destino", "Data_Informada", "Gravado_Em", "Observacao"}, MissingField.UseNull),
    Primeiros = Table.Group(Table.SelectRows(tbAquecimento, each [Id_Reforma] <> null), {"Id_Reforma"},
        {{"Primeiro", each Table.Min(_, "ID"), type record}}),
    Cadastro = Table.FromRecords(Primeiros[Primeiro], Table.ColumnNames(tbAquecimento), MissingField.UseNull),
    Base = Table.Combine({
        Eventos(Cadastro, "Primeira medição térmica registrada", null, null),
        Eventos(tbChecklistInicial, "Checklist Inicial", null, null),
        Eventos(tbConcretoFundo, "Concreto de Fundo", "Dt", null),
        Eventos(tbSoleira, "Soleira", "Dt", null),
        Eventos(tbCabeceira, "Cabeceira", "Dt", null),
        Eventos(tbBlocos, "Colocação de Blocos", "Dt", null),
        Eventos(tbRevestimentoLateral, "Revestimento Lateral", "Dt", null),
        Eventos(tbJuntas, "Socagem Juntas", "Dt", null),
        Eventos(tbSocagem, "Socagem Rampas", "Dt", null),
        Eventos(Table.SelectRows(tbBarraBloco, each [Dt_Inicio] <> null), "Enguzamento · início informado", "Dt_Inicio", null),
        Eventos(Table.SelectRows(tbBarraBloco, each [Dt_Final] <> null), "Enguzamento · fim informado", "Dt_Final", null),
        Eventos(Table.SelectRows(tbConsolidado, each [Dt_Carregamento_Aquec] <> null), "Envio ao aquecimento informado", "Dt_Carregamento_Aquec", "Baia_Aquec"),
        Eventos(Table.SelectRows(tbAquecimento, each [Dt_Medicao] <> null), "Medição térmica registrada", "Dt_Medicao", "Baia_Aquec"),
        Eventos(Table.SelectRows(tbConsolidado, each [Dt_Carregamento_Forno] <> null), "Carregamento no forno informado", "Dt_Carregamento_Forno", "Forno"),
        Eventos(Table.SelectRows(tbConsolidado, each [Dt_Carregamento_Aquec] = null and [Dt_Carregamento_Forno] = null), "Consolidação sem data informada", null, "Baia_Aquec")
    }),
    Tipos = Table.TransformColumnTypes(Base, {{"Id_Reforma", Int64.Type}, {"ID_Origem", type text},
        {"Evento", type text}, {"Baia", type text}, {"Baia_Destino", type text},
        {"Data_Informada", type datetime}, {"Gravado_Em", type datetime}, {"Observacao", type text}}),
    Referencia = Table.AddColumn(Tipos, "Data_Referencia", each
        if [Data_Informada] <> null then [Data_Informada] else [Gravado_Em], type datetime)
 ,
    Origem = Table.AddColumn(Referencia, "Origem_Data", each if [Data_Informada] <> null then "Data informada" else "Criação do registro", type text)
in
    Origem
)
