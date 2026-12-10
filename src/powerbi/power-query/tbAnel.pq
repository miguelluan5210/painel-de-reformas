let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbAnel = BD_Processo{[Schema="dbo",Item="tbAnel"]}[Data],
    #"Valor Substituído" = Table.ReplaceValue(dbo_tbAnel,#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Data_Deslig"})
in
    #"Valor Substituído"
