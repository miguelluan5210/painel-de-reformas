let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbRevestimentos = BD_Processo{[Schema="dbo",Item="tbRevestimentos"]}[Data],
    #"Valor Substituído" = Table.ReplaceValue(Table.ReplaceValue(dbo_tbRevestimentos,"NA","",Replacer.ReplaceValue,{"Observacao"}),"NA","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Valor Substituído1" = Table.ReplaceValue(#"Valor Substituído"," ","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Valor Substituído2" = Table.ReplaceValue(#"Valor Substituído1","-","",Replacer.ReplaceText,{"Tijolo_Isolante", "Tijolo_Semi_Isolante", "Tijolo_Refratario", "Bloco_Fundo", "Cimento_Assent", "Cimento_Isolante", "Cimento_Alum", "Bloco_Lateral", "Concreto_Bloco", "Chamote", "La_de_Rocha", "Pasta_Catodica", "Tipo_Rev", "Tipo_Aq", "Anodo", "Sala_Forno", "Status", "Enguzamento"}),
    #"Texto em Maiúscula" = Table.TransformColumns(#"Valor Substituído2",{{"Tijolo_Isolante", Text.Upper, type text}, {"Tijolo_Semi_Isolante", Text.Upper, type text}, {"Tijolo_Refratario", Text.Upper, type text}, {"Bloco_Fundo", Text.Upper, type text}, {"Cimento_Assent", Text.Upper, type text}, {"Cimento_Isolante", Text.Upper, type text}, {"Cimento_Alum", Text.Upper, type text}, {"Bloco_Lateral", Text.Upper, type text}, {"Concreto_Bloco", Text.Upper, type text}, {"Chamote", Text.Upper, type text}, {"La_de_Rocha", Text.Upper, type text}, {"Pasta_Catodica", Text.Upper, type text}, {"Tipo_Rev", Text.Upper, type text}, {"Tipo_Aq", Text.Upper, type text}, {"Anodo", Text.Upper, type text}, {"Sala_Forno", Text.Upper, type text}, {"Status", Text.Upper, type text}, {"Enguzamento", Text.Upper, type text}}),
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
                else if List.Contains({"Fornecedor D","Fornecedor D P25","Fornecedor D Fornecedor E","Fornecedor D Fornecedor F","Fornecedor E","Fornecedor E P24"}, _) then "Fornecedor F Fornecedor D"
                else if List.Contains({"Fornecedor M","Fornecedor M"}, _) then "Fornecedor M"
                else if List.Contains({"Fornecedor H P32","Fornecedor H P32 BX1","Fornecedor H P32 X1"}, _) then "Fornecedor H P32"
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
                        "Fornecedor C P23",
                        "Fornecedor C",
                        "Fornecedor C"
                    }, _
                ) then "Fornecedor C"
                else if _ = "Fornecedor C P22" then "Fornecedor C P22"
                else if List.Contains({"Fornecedor D","Fornecedor D P25"}, _) then "Fornecedor F Fornecedor D"
                else if List.Contains({"Fornecedor M","Fornecedor M"}, _) then "Fornecedor M"
                else if _ = "NA" then "-"
                else if _ = "Fornecedor O" then "Fornecedor O"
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
                            "Fornecedor C",
                            "Fornecedor C",
                            "Fornecedor C"
                        },
                        Valor
                    ) then "Fornecedor C"

                    else if List.Contains(
                        {
                            "Fornecedor A P28",
                            "Fornecedor A P26",
                            "CAMA FEITA COM CHAMOTE // P28"
                        },
                        Valor
                    ) then "Fornecedor A"

                    else if Valor = "Fornecedor D" then "Fornecedor F Fornecedor D"

                    else if List.Contains(
                        {
                            "Fornecedor G P21",
                            "Fornecedor G",
                            "Fornecedor G P21"
                        },
                        Valor
                    ) then "Fornecedor G P21"

                    else if Valor = "NA" or Valor = "?" then "-"

                    else if Valor = "Fornecedor N" then "Fornecedor N"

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
                            "Fornecedor K",
                            "Fornecedor K P15"
                        },
                        Valor
                    ) then "Fornecedor K P15"

                    else if List.Contains(
                        {
                            "Fornecedor I",
                            "Fornecedor I P17",
                            "Fornecedor I P18"
                        },
                        Valor
                    ) then "Fornecedor I P18"

                    else if List.Contains(
                        {
                            "Fornecedor J",
                            "Fornecedor J P13"
                        },
                        Valor
                    ) then "Fornecedor J P13"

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
                            "Fornecedor B P20"
                        },
                        Valor
                    ) then "Fornecedor B P20"

                    else if List.Contains(
                        {
                            "Fornecedor L",
                            "Fornecedor L",
                            "Fornecedor L P5"
                        },
                        Valor
                    ) then "Fornecedor L P5"

                    else if Valor = "NA" then "-"

                    else if Valor = "Fornecedor N" then "Fornecedor N"

                    else if Valor = "Fornecedor J" then "Fornecedor J P14"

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
                            "Fornecedor K",
                            "Fornecedor K",
                            "Fornecedor K P16"
                        },
                        Valor
                    ) then "Fornecedor K P16"

                    else if List.Contains(
                        {
                            "Fornecedor I",
                            "Fornecedor I P19"
                        },
                        Valor
                    ) then "Fornecedor I P19"

                    else if List.Contains(
                        {
                            "Fornecedor J",
                            "Fornecedor J P13"
                        },
                        Valor
                    ) then "Fornecedor J P13"

                    else if Valor = "NA" then "-"

                    else Valor,
            type text
        }
    }
)
in
    Personalizar8
