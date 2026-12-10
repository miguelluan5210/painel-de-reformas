let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbRevestimentos = BD_Processo{[Schema="dbo",Item="tbRevestimentos"]}[Data],
    #"Valor Substituído" = Table.ReplaceValue(dbo_tbRevestimentos,"NA","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Observacao", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Valor Substituído1" = Table.ReplaceValue(#"Valor Substituído"," ","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Observacao", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Valor Substituído2" = Table.ReplaceValue(#"Valor Substituído1","-","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Observacao", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Texto em Maiúscula" = Table.TransformColumns(#"Valor Substituído2",{{"Tijolo_Isolante", Text.Upper, type text}, {"Tijolo_Semi_Isolante", Text.Upper, type text}, {"Tijolo_Refratario", Text.Upper, type text}, {"Bloco_Fundo", Text.Upper, type text}, {"Cimento_Assent", Text.Upper, type text}, {"Cimento_Isolante", Text.Upper, type text}, {"Cimento_Alum", Text.Upper, type text}, {"Bloco_Lateral", Text.Upper, type text}, {"Concreto_Bloco", Text.Upper, type text}, {"Chamote", Text.Upper, type text}, {"La_de_Rocha", Text.Upper, type text}, {"Pasta_Catodica", Text.Upper, type text}, {"Observacao", Text.Upper, type text}, {"Tipo_Rev", Text.Upper, type text}, {"Tipo_Aq", Text.Upper, type text}, {"Anodo", Text.Upper, type text}, {"Sala_Forno", Text.Upper, type text}, {"Status", Text.Upper, type text}, {"Enguzamento", Text.Upper, type text}}),
    #"Texto Limpo" = Table.TransformColumns(#"Texto em Maiúscula",{{"Tijolo_Isolante", Text.Clean, type text}, {"Tijolo_Semi_Isolante", Text.Clean, type text}, {"Tijolo_Refratario", Text.Clean, type text}, {"Bloco_Fundo", Text.Clean, type text}, {"Cimento_Assent", Text.Clean, type text}, {"Cimento_Isolante", Text.Clean, type text}, {"Cimento_Alum", Text.Clean, type text}, {"Bloco_Lateral", Text.Clean, type text}, {"Concreto_Bloco", Text.Clean, type text}, {"Chamote", Text.Clean, type text}, {"La_de_Rocha", Text.Clean, type text}, {"Pasta_Catodica", Text.Clean, type text}, {"Observacao", Text.Clean, type text}, {"Tipo_Rev", Text.Clean, type text}, {"Tipo_Aq", Text.Clean, type text}, {"Anodo", Text.Clean, type text}, {"Sala_Forno", Text.Clean, type text}, {"Status", Text.Clean, type text}, {"Enguzamento", Text.Clean, type text}}),
    Personalizar1 = Table.TransformColumns(
    #"Texto Limpo",
    List.Transform(
        {
            "Tijolo_Isolante","Tijolo_Semi_Isolante","Tijolo_Refratario","Bloco_Fundo","Cimento_Assent",
            "Cimento_Isolante","Cimento_Alum","Bloco_Lateral","Concreto_Bloco","Chamote","La_de_Rocha",
            "Pasta_Catodica","Observacao","Tipo_Rev","Tipo_Aq","Anodo","Sala_Forno","Status","Enguzamento"
        },
        (c) => {
            c,
            (v) =>
                let
                    t0 = if v = null then null else Text.From(v),
                    t1 = if t0 = null then null else Text.Clean(t0),
                    t2 = if t1 = null then null else Text.Replace(t1, Character.FromNumber(160), " "),   // NBSP -> espaço normal
                    t3 = if t2 = null then null else Text.Trim(t2),
                    t4 = if t3 = "" then null else t3   // vazio vira null
                in
                    t4,
            type text
        }
    )
),
    Personalizar2 = Table.TransformColumns(
    Personalizar1,
    {
        {"Bloco_Fundo", each Text.Trim(Text.From(_)), type text},
        {"Bloco_Lateral", each Text.Trim(Text.From(_)), type text},
        {"Pasta_Catodica", each Text.Trim(Text.From(_)), type text},
        {"Tijolo_Isolante", each Text.Trim(Text.From(_)), type text},
        {"Tijolo_Refratario", each Text.Trim(Text.From(_)), type text},
        {"Tijolo_Semi_Isolante", each Text.Trim(Text.From(_)), type text}
    }
),
    Personalizar3 = Table.TransformColumns(
    Personalizar2,
    {
        {"Bloco_Fundo",
            each
                if _ = "?" then "-"
                else if List.Contains({"Fornecedor D","Fornecedor D RUC","Fornecedor D Fornecedor E","Fornecedor D Fornecedor F","Fornecedor E","Fornecedor E K8"}, _) then "Fornecedor F Fornecedor D"
                else if List.Contains({"ENERGOPROM","ENERGOPRON"}, _) then "ENERGOPRON"
                else if List.Contains({"Fornecedor H SK","SEC SK BX1","SEC SK X1"}, _) then "Fornecedor H SK"
                else _,
            type text
        }
    }
),
    Personalizar4 = Table.TransformColumns(
    #"Personalizar3",
    {
        {"Bloco_Lateral",
            each
                if List.Contains(
                    {
                        "Fornecedor C",
                        "        Fornecedor C",
                        "       Fornecedor C",
                        "Fornecedor C S3",
                        "Fornecedor C",
                        "CARBOVIX"
                    }, _
                ) then "Fornecedor C"
                else if _ = "Fornecedor C S30" then "Fornecedor C S30"
                else if List.Contains({"Fornecedor D","Fornecedor D RUC"}, _) then "Fornecedor F Fornecedor D"
                else if List.Contains({"ENERGOPROM","ENERGOPRON"}, _) then "ENERGOPRON"
                else if _ = "NA" then "-"
                else if _ = "Ukagrafit" then "UKAGRAFIT"
                else _,
            type text
        }
    }
),
    Personalizar5 = Table.TransformColumns(
    #"Personalizar4",
    {
        {"Pasta_Catodica",
            each
                let
                    Valor = Text.Trim(_)
                in
                    if List.Contains(
                        {
                            "Fornecedor C",
                            "Fornecedor C",
                            "CARBONNVIX",
                            "Fornecedor C",
                            "CARBOVIX"
                        },
                        Valor
                    ) then "Fornecedor C"

                    else if List.Contains(
                        {
                            "Fornecedor A RP",
                            "Fornecedor A RP-E",
                            "CAMA FEITA COM CHAMOTE // RP-E"
                        },
                        Valor
                    ) then "Fornecedor A"

                    else if Valor = "Fornecedor D" then "Fornecedor F Fornecedor D"

                    else if List.Contains(
                        {
                            "Fornecedor G T30",
                            "Fornecedor G",
                            "Fornecedor G T30"
                        },
                        Valor
                    ) then "Fornecedor G T30"

                    else if Valor = "NA" or Valor = "?" then "-"

                    else if Valor = "SIMONSEM" then "SIMONSEN"

                    else Valor,
            type text
        }
    }
),
    Personalizar6 = Table.TransformColumns(
    #"Personalizar5",
    {
        {"Tijolo_Isolante",
            each
                let
                    Valor = Text.Trim(_)
                in
                    if List.Contains(
                        {
                            "Mosconi",
                            "Mosconi AB 55"
                        },
                        Valor
                    ) then "Mosconi AB 55"

                    else if List.Contains(
                        {
                            "Fornecedor I",
                            "Fornecedor I Hiporos",
                            "Fornecedor I Poros"
                        },
                        Valor
                    ) then "Fornecedor I Poros"

                    else if List.Contains(
                        {
                            "Fornecedor J",
                            "Fornecedor J RI-1308"
                        },
                        Valor
                    ) then "Fornecedor J RI-1308"

                    else if Valor = "NA" then "-"

                    else Valor,
            type text
        }
    }
),
    Personalizar7 = Table.TransformColumns(
    #"Personalizar6",
    {
        {"Tijolo_Refratario",
            each
                let
                    Valor = Text.Trim(_)
                in
                    if List.Contains(
                        {
                            "Fornecedor B",
                            "Fornecedor B B40"
                        },
                        Valor
                    ) then "Fornecedor B B40"

                    else if List.Contains(
                        {
                            "ALUM-IBAR",
                            "IBAR",
                            "Ibar SA Alum"
                        },
                        Valor
                    ) then "Ibar SA Alum"

                    else if Valor = "NA" then "-"

                    else if Valor = "SIMONSEM" then "SIMONSEN"

                    else if Valor = "Fornecedor J" then "Fornecedor J T-45"

                    else Valor,
            type text
        }
    }
),
    Personalizar8 = Table.TransformColumns(
    #"Personalizar7",
    {
        {"Tijolo_Semi_Isolante",
            each
                let
                    Valor = Text.Trim(_)
                in
                    if List.Contains(
                        {
                            "MOSCONI",
                            "Mosconi",
                            "Mosconi AB 70"
                        },
                        Valor
                    ) then "Mosconi AB 70"

                    else if List.Contains(
                        {
                            "Fornecedor I",
                            "Fornecedor I Supra"
                        },
                        Valor
                    ) then "Fornecedor I Supra"

                    else if List.Contains(
                        {
                            "Fornecedor J",
                            "Fornecedor J RI-1308"
                        },
                        Valor
                    ) then "Fornecedor J RI-1308"

                    else if Valor = "NA" then "-"

                    else Valor,
            type text
        }
    }
)
in
    Personalizar8
