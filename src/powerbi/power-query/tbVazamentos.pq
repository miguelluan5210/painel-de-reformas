let
    Fonte = Sql.Databases("servidor-sql", [CreateNavigationProperties=false]),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbOcorrencias = BD_Processo{[Schema="dbo",Item="tbOcorrencias"]}[Data],
    #"Valor Substituído" = Table.ReplaceValue(dbo_tbOcorrencias,"Cab.A","Cab. A",Replacer.ReplaceText,{"Cd_Lado"})
in
    #"Valor Substituído"
