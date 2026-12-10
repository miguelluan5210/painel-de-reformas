let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbReforma = BD_Processo{[Schema="dbo",Item="tbReforma"]}[Data]
in
    dbo_tbReforma
