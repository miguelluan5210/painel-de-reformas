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
    // Contract: operational fields only; zero is a valid measurement.
    // Optional observations do not change the denominator. IDs and system metadata are excluded.
    Preenchido = (v as any) as logical =>
        if v = null then false
        else if Value.Is(v, type text) then Text.Length(Text.Trim(v)) > 0
        else true,
    ColunasSaida = {"Id_Reforma", "Etapa", "Campos_Esperados", "Campos_Preenchidos",
        "Percentual", "Tem_Dados", "Ultimo_ID"},
    PrepararEtapa = (Tabela as table, Nome as text, Campos as list) as table =>
        let
            Validos = Table.SelectRows(Tabela, each [Id_Reforma] <> null and [ID] <> null),
            Ultimos = Table.Group(Validos, {"Id_Reforma"}, {{"Registro", each Table.Max(_, "ID"), type record}}),
            Linhas = List.Transform(Ultimos[Registro], (r) =>
                let N = List.Count(List.Select(Campos, (c) => Preenchido(Record.FieldOrDefault(r,c,null)))),
                    E = List.Count(Campos)
                in [Id_Reforma=Int64.From(r[Id_Reforma]), Etapa=Nome, Campos_Esperados=E,
                    Campos_Preenchidos=N, Percentual=N/E,
                    Tem_Dados=N > 0 or Preenchido(Record.FieldOrDefault(r,"Observ",null)), Ultimo_ID=Int64.From(r[ID])])
        in Table.FromRecords(Linhas, ColunasSaida, MissingField.UseNull),
    DadosChecklist = Table.SelectColumns(tbChecklistInicial,
        {"Id_Reforma","ID","Item","Check","Medicao","Medicao_2","Medicao_3","Observ"}, MissingField.UseNull),
    ChecklistValido = Table.SelectRows(DadosChecklist, each [Id_Reforma] <> null and [ID] <> null and List.Contains({1..8}, [Item])),
    UltimosItens = Table.Group(ChecklistValido, {"Id_Reforma","Item"}, {{"Registro", each Table.Max(_, "ID"), type record}}),
    ReformasChecklist = Table.Group(UltimosItens, {"Id_Reforma"}, {{"Registros", each [Registro], type list}}),
    LinhasChecklist = List.Transform(Table.ToRecords(ReformasChecklist), (g) =>
        let
            R = g[Registros],
            Contar = (r as record) as number =>
                let C = if r[Item] = 6 then {"Check"}
                    else if List.Contains({2,8}, r[Item]) then {"Check","Medicao","Medicao_2","Medicao_3"}
                    else {"Check","Medicao"}
                in List.Count(List.Select(C, (c) => Preenchido(Record.FieldOrDefault(r,c,null)))),
            N = List.Sum(List.Transform(R, each Contar(_))),
            TemObservacao = List.AnyTrue(List.Transform(R, each Preenchido(Record.FieldOrDefault(_,"Observ",null))))
        in [Id_Reforma=Int64.From(g[Id_Reforma]), Etapa="Checklist Inicial", Campos_Esperados=19,
            Campos_Preenchidos=N, Percentual=N/19, Tem_Dados=N > 0 or TemObservacao,
            Ultimo_ID=List.Max(List.Transform(R, each [ID]))]),
    Checklist = Table.FromRecords(LinhasChecklist, ColunasSaida, MissingField.UseNull),
    Dados_tbConcretoFundo = Table.SelectColumns(#"tbConcretoFundo", {"Id_Reforma", "ID", "Observ", "Dt", "Turno", "Chamote", "Chamote_Lote", "Cimento", "Cimento_Lote", "Qtd_Agua", "Mistura", "Altura_A1", "Altura_A2", "Altura_A3", "Altura_B1", "Altura_B2", "Altura_B3", "Altura_C1", "Altura_C2", "Altura_C3"}, MissingField.UseNull),
    Dados_tbSoleira = Table.SelectColumns(#"tbSoleira", {"Id_Reforma", "ID", "Observ", "Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Semi_Isolante", "Tijolo_Semi_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "La_Rocha", "La_Rocha_Lote", "Argamassa", "Argamassa_Lote", "Qtd_Agua", "Qtd_Saco", "A1_ConcretoFundo", "A2_ConcretoFundo", "A3_ConcretoFundo", "B1_ConcretoFundo", "B2_ConcretoFundo", "B3_ConcretoFundo", "C1_ConcretoFundo", "C2_ConcretoFundo", "C3_ConcretoFundo", "A1_Soleira", "A2_Soleira", "A3_Soleira", "B1_Soleira", "B2_Soleira", "B3_Soleira", "C1_Soleira", "C2_Soleira", "C3_Soleira"}, MissingField.UseNull),
    Dados_tbCabeceira = Table.SelectColumns(#"tbCabeceira", {"Id_Reforma", "ID", "Observ", "Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua"}, MissingField.UseNull),
    Dados_tbBlocos = Table.SelectColumns(#"tbBlocos", {"Id_Reforma", "ID", "Observ", "Id_BarraBloco", "Turno", "Dt", "BlocoFundo", "BlocoFundo_Lote", "Cama_Nivelamento", "Cama_Nivelamento_Lote", "Cimento_Isolante", "Cimento_Isolante_Lote", "A1_Bloco", "A2_Bloco", "A3_Bloco", "B1_Bloco", "B2_Bloco", "B3_Bloco", "C1_Bloco", "C2_Bloco", "C3_Bloco", "D1_Bloco", "D2_Bloco", "D3_Bloco", "E1_Bloco", "E2_Bloco", "E3_Bloco", "F1_Bloco", "F2_Bloco", "F3_Bloco", "G1_Bloco", "G2_Bloco", "G3_Bloco", "H1_Bloco", "H2_Bloco", "H3_Bloco", "I1_Bloco", "I2_Bloco", "I3_Bloco", "J1_Bloco", "J2_Bloco", "J3_Bloco", "K1_Bloco", "K2_Bloco", "K3_Bloco", "L1_Bloco", "L2_Bloco", "L3_Bloco", "M1_Bloco", "M2_Bloco", "M3_Bloco"}, MissingField.UseNull),
    Dados_tbRevestimentoLateral = Table.SelectColumns(#"tbRevestimentoLateral", {"Id_Reforma", "ID", "Observ", "Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tipo_Montagem", "Tijolo_Refratario_Lote", "Bloco_Lateral", "Bloco_Lateral_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua", "Carbeto_Silicio", "Carbeto_Silicio_Lote", "Carbeto_Silicio_Qtd_Saco", "Carbeto_Silicio_Qtd_Agua"}, MissingField.UseNull),
    Dados_tbJuntas = Table.SelectColumns(#"tbJuntas", {"Id_Reforma", "ID", "Observ", "Turno", "Dt", "Pasta_Catodica", "Pasta_Catodica_Lote", "Junta1_1", "Junta1_2", "Junta1_3", "Junta1_4", "Junta1_5", "Junta1_6", "Junta2_1", "Junta2_2", "Junta2_3", "Junta2_4", "Junta2_5", "Junta2_6", "Junta3_1", "Junta3_2", "Junta3_3", "Junta3_4", "Junta3_5", "Junta3_6", "Junta4_1", "Junta4_2", "Junta4_3", "Junta4_4", "Junta4_5", "Junta4_6", "Junta5_1", "Junta5_2", "Junta5_3", "Junta5_4", "Junta5_5", "Junta5_6", "Junta6_1", "Junta6_2", "Junta6_3", "Junta6_4", "Junta6_5", "Junta6_6", "Junta7_1", "Junta7_2", "Junta7_3", "Junta7_4", "Junta7_5", "Junta7_6", "Junta8_1", "Junta8_2", "Junta8_3", "Junta8_4", "Junta8_5", "Junta8_6", "Junta9_1", "Junta9_2", "Junta9_3", "Junta9_4", "Junta9_5", "Junta9_6", "Junta10_1", "Junta10_2", "Junta10_3", "Junta10_4", "Junta10_5", "Junta10_6", "Junta11_1", "Junta11_2", "Junta11_3", "Junta11_4", "Junta11_5", "Junta11_6", "Junta12_1", "Junta12_2", "Junta12_3", "Junta12_4", "Junta12_5", "Junta12_6", "LateralExterna_1", "LateralExterna_2", "LateralExterna_3", "LateralExterna_4", "LateralExterna_5", "LateralExterna_6", "LateralInterna_1", "LateralInterna_2", "LateralInterna_3", "LateralInterna_4", "LateralInterna_5", "LateralInterna_6", "CabA_1", "CabA_2", "CabA_3", "CabA_4", "CabA_5", "CabA_6", "CabB_1", "CabB_2", "CabB_3", "CabB_4", "CabB_5", "CabB_6"}, MissingField.UseNull),
    Dados_tbSocagem = Table.SelectColumns(#"tbSocagem", {"Id_Reforma", "ID", "Observ", "Dt", "Turno", "Rampa_CabA_Ponto1_1", "Rampa_CabA_Ponto1_2", "Rampa_CabA_Ponto1_3", "Rampa_CabA_Ponto1_4", "Rampa_CabA_Ponto1_5", "Rampa_CabA_Ponto1_6", "Rampa_CabA_Ponto2_1", "Rampa_CabA_Ponto2_2", "Rampa_CabA_Ponto2_3", "Rampa_CabA_Ponto2_4", "Rampa_CabA_Ponto2_5", "Rampa_CabA_Ponto2_6", "Rampa_CabA_Ponto3_1", "Rampa_CabA_Ponto3_2", "Rampa_CabA_Ponto3_3", "Rampa_CabA_Ponto3_4", "Rampa_CabA_Ponto3_5", "Rampa_CabA_Ponto3_6", "Rampa_CabB_Ponto1_1", "Rampa_CabB_Ponto1_2", "Rampa_CabB_Ponto1_3", "Rampa_CabB_Ponto1_4", "Rampa_CabB_Ponto1_5", "Rampa_CabB_Ponto1_6", "Rampa_CabB_Ponto2_1", "Rampa_CabB_Ponto2_2", "Rampa_CabB_Ponto2_3", "Rampa_CabB_Ponto2_4", "Rampa_CabB_Ponto2_5", "Rampa_CabB_Ponto2_6", "Rampa_CabB_Ponto3_1", "Rampa_CabB_Ponto3_2", "Rampa_CabB_Ponto3_3", "Rampa_CabB_Ponto3_4", "Rampa_CabB_Ponto3_5", "Rampa_CabB_Ponto3_6", "Rampa_LatExt_Ponto1_1", "Rampa_LatExt_Ponto1_2", "Rampa_LatExt_Ponto1_3", "Rampa_LatExt_Ponto1_4", "Rampa_LatExt_Ponto1_5", "Rampa_LatExt_Ponto1_6", "Rampa_LatExt_Ponto2_1", "Rampa_LatExt_Ponto2_2", "Rampa_LatExt_Ponto2_3", "Rampa_LatExt_Ponto2_4", "Rampa_LatExt_Ponto2_5", "Rampa_LatExt_Ponto2_6", "Rampa_LatExt_Ponto3_1", "Rampa_LatExt_Ponto3_2", "Rampa_LatExt_Ponto3_3", "Rampa_LatExt_Ponto3_4", "Rampa_LatExt_Ponto3_5", "Rampa_LatExt_Ponto3_6", "Rampa_LatInt_Ponto1_1", "Rampa_LatInt_Ponto1_2", "Rampa_LatInt_Ponto1_3", "Rampa_LatInt_Ponto1_4", "Rampa_LatInt_Ponto1_5", "Rampa_LatInt_Ponto1_6", "Rampa_LatInt_Ponto2_1", "Rampa_LatInt_Ponto2_2", "Rampa_LatInt_Ponto2_3", "Rampa_LatInt_Ponto2_4", "Rampa_LatInt_Ponto2_5", "Rampa_LatInt_Ponto2_6", "Rampa_LatInt_Ponto3_1", "Rampa_LatInt_Ponto3_2", "Rampa_LatInt_Ponto3_3", "Rampa_LatInt_Ponto3_4", "Rampa_LatInt_Ponto3_5", "Rampa_LatInt_Ponto3_6"}, MissingField.UseNull),
    Resultado = Table.Combine({Checklist, PrepararEtapa(Dados_tbConcretoFundo, "Concreto de Fundo", {"Dt", "Turno", "Chamote", "Chamote_Lote", "Cimento", "Cimento_Lote", "Qtd_Agua", "Mistura", "Altura_A1", "Altura_A2", "Altura_A3", "Altura_B1", "Altura_B2", "Altura_B3", "Altura_C1", "Altura_C2", "Altura_C3"}),
        PrepararEtapa(Dados_tbSoleira, "Soleira", {"Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Semi_Isolante", "Tijolo_Semi_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "La_Rocha", "La_Rocha_Lote", "Argamassa", "Argamassa_Lote", "Qtd_Agua", "Qtd_Saco", "A1_ConcretoFundo", "A2_ConcretoFundo", "A3_ConcretoFundo", "B1_ConcretoFundo", "B2_ConcretoFundo", "B3_ConcretoFundo", "C1_ConcretoFundo", "C2_ConcretoFundo", "C3_ConcretoFundo", "A1_Soleira", "A2_Soleira", "A3_Soleira", "B1_Soleira", "B2_Soleira", "B3_Soleira", "C1_Soleira", "C2_Soleira", "C3_Soleira"}),
        PrepararEtapa(Dados_tbCabeceira, "Cabeceira", {"Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tijolo_Refratario_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua"}),
        PrepararEtapa(Dados_tbBlocos, "Colocação de Blocos", {"Id_BarraBloco", "Turno", "Dt", "BlocoFundo", "BlocoFundo_Lote", "Cama_Nivelamento", "Cama_Nivelamento_Lote", "Cimento_Isolante", "Cimento_Isolante_Lote", "A1_Bloco", "A2_Bloco", "A3_Bloco", "B1_Bloco", "B2_Bloco", "B3_Bloco", "C1_Bloco", "C2_Bloco", "C3_Bloco", "D1_Bloco", "D2_Bloco", "D3_Bloco", "E1_Bloco", "E2_Bloco", "E3_Bloco", "F1_Bloco", "F2_Bloco", "F3_Bloco", "G1_Bloco", "G2_Bloco", "G3_Bloco", "H1_Bloco", "H2_Bloco", "H3_Bloco", "I1_Bloco", "I2_Bloco", "I3_Bloco", "J1_Bloco", "J2_Bloco", "J3_Bloco", "K1_Bloco", "K2_Bloco", "K3_Bloco", "L1_Bloco", "L2_Bloco", "L3_Bloco", "M1_Bloco", "M2_Bloco", "M3_Bloco"}),
        PrepararEtapa(Dados_tbRevestimentoLateral, "Revestimento Lateral", {"Dt", "Turno", "Tijolo_Isolante", "Tijolo_Isolante_Lote", "Tijolo_Refratario", "Tipo_Montagem", "Tijolo_Refratario_Lote", "Bloco_Lateral", "Bloco_Lateral_Lote", "Chamote", "Chamote_Lote", "Chamote_Qtd_Saco", "Cimento", "Cimento_Lote", "Cimento_Qtd_Saco", "Cimento_Qtd_Agua", "Argamassa", "Argamassa_Lote", "Argamassa_Qtd_Saco", "Argamassa_Qtd_Agua", "Carbeto_Silicio", "Carbeto_Silicio_Lote", "Carbeto_Silicio_Qtd_Saco", "Carbeto_Silicio_Qtd_Agua"}),
        PrepararEtapa(Dados_tbJuntas, "Socagem Juntas", {"Turno", "Dt", "Pasta_Catodica", "Pasta_Catodica_Lote", "Junta1_1", "Junta1_2", "Junta1_3", "Junta1_4", "Junta1_5", "Junta1_6", "Junta2_1", "Junta2_2", "Junta2_3", "Junta2_4", "Junta2_5", "Junta2_6", "Junta3_1", "Junta3_2", "Junta3_3", "Junta3_4", "Junta3_5", "Junta3_6", "Junta4_1", "Junta4_2", "Junta4_3", "Junta4_4", "Junta4_5", "Junta4_6", "Junta5_1", "Junta5_2", "Junta5_3", "Junta5_4", "Junta5_5", "Junta5_6", "Junta6_1", "Junta6_2", "Junta6_3", "Junta6_4", "Junta6_5", "Junta6_6", "Junta7_1", "Junta7_2", "Junta7_3", "Junta7_4", "Junta7_5", "Junta7_6", "Junta8_1", "Junta8_2", "Junta8_3", "Junta8_4", "Junta8_5", "Junta8_6", "Junta9_1", "Junta9_2", "Junta9_3", "Junta9_4", "Junta9_5", "Junta9_6", "Junta10_1", "Junta10_2", "Junta10_3", "Junta10_4", "Junta10_5", "Junta10_6", "Junta11_1", "Junta11_2", "Junta11_3", "Junta11_4", "Junta11_5", "Junta11_6", "Junta12_1", "Junta12_2", "Junta12_3", "Junta12_4", "Junta12_5", "Junta12_6", "LateralExterna_1", "LateralExterna_2", "LateralExterna_3", "LateralExterna_4", "LateralExterna_5", "LateralExterna_6", "LateralInterna_1", "LateralInterna_2", "LateralInterna_3", "LateralInterna_4", "LateralInterna_5", "LateralInterna_6", "CabA_1", "CabA_2", "CabA_3", "CabA_4", "CabA_5", "CabA_6", "CabB_1", "CabB_2", "CabB_3", "CabB_4", "CabB_5", "CabB_6"}),
        PrepararEtapa(Dados_tbSocagem, "Socagem Rampas", {"Dt", "Turno", "Rampa_CabA_Ponto1_1", "Rampa_CabA_Ponto1_2", "Rampa_CabA_Ponto1_3", "Rampa_CabA_Ponto1_4", "Rampa_CabA_Ponto1_5", "Rampa_CabA_Ponto1_6", "Rampa_CabA_Ponto2_1", "Rampa_CabA_Ponto2_2", "Rampa_CabA_Ponto2_3", "Rampa_CabA_Ponto2_4", "Rampa_CabA_Ponto2_5", "Rampa_CabA_Ponto2_6", "Rampa_CabA_Ponto3_1", "Rampa_CabA_Ponto3_2", "Rampa_CabA_Ponto3_3", "Rampa_CabA_Ponto3_4", "Rampa_CabA_Ponto3_5", "Rampa_CabA_Ponto3_6", "Rampa_CabB_Ponto1_1", "Rampa_CabB_Ponto1_2", "Rampa_CabB_Ponto1_3", "Rampa_CabB_Ponto1_4", "Rampa_CabB_Ponto1_5", "Rampa_CabB_Ponto1_6", "Rampa_CabB_Ponto2_1", "Rampa_CabB_Ponto2_2", "Rampa_CabB_Ponto2_3", "Rampa_CabB_Ponto2_4", "Rampa_CabB_Ponto2_5", "Rampa_CabB_Ponto2_6", "Rampa_CabB_Ponto3_1", "Rampa_CabB_Ponto3_2", "Rampa_CabB_Ponto3_3", "Rampa_CabB_Ponto3_4", "Rampa_CabB_Ponto3_5", "Rampa_CabB_Ponto3_6", "Rampa_LatExt_Ponto1_1", "Rampa_LatExt_Ponto1_2", "Rampa_LatExt_Ponto1_3", "Rampa_LatExt_Ponto1_4", "Rampa_LatExt_Ponto1_5", "Rampa_LatExt_Ponto1_6", "Rampa_LatExt_Ponto2_1", "Rampa_LatExt_Ponto2_2", "Rampa_LatExt_Ponto2_3", "Rampa_LatExt_Ponto2_4", "Rampa_LatExt_Ponto2_5", "Rampa_LatExt_Ponto2_6", "Rampa_LatExt_Ponto3_1", "Rampa_LatExt_Ponto3_2", "Rampa_LatExt_Ponto3_3", "Rampa_LatExt_Ponto3_4", "Rampa_LatExt_Ponto3_5", "Rampa_LatExt_Ponto3_6", "Rampa_LatInt_Ponto1_1", "Rampa_LatInt_Ponto1_2", "Rampa_LatInt_Ponto1_3", "Rampa_LatInt_Ponto1_4", "Rampa_LatInt_Ponto1_5", "Rampa_LatInt_Ponto1_6", "Rampa_LatInt_Ponto2_1", "Rampa_LatInt_Ponto2_2", "Rampa_LatInt_Ponto2_3", "Rampa_LatInt_Ponto2_4", "Rampa_LatInt_Ponto2_5", "Rampa_LatInt_Ponto2_6", "Rampa_LatInt_Ponto3_1", "Rampa_LatInt_Ponto3_2", "Rampa_LatInt_Ponto3_3", "Rampa_LatInt_Ponto3_4", "Rampa_LatInt_Ponto3_5", "Rampa_LatInt_Ponto3_6"})}),
    Tipado = Table.TransformColumnTypes(Resultado, {
        {"Id_Reforma", Int64.Type}, {"Etapa", type text}, {"Campos_Esperados", Int64.Type},
        {"Campos_Preenchidos", Int64.Type}, {"Percentual", type number},
        {"Tem_Dados", type logical}, {"Ultimo_ID", Int64.Type}}, "pt-BR")
in
    Tipado
)
