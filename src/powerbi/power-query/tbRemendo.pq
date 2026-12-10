let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbRemendo = BD_Processo{[Schema="dbo",Item="tbRemendo"]}[Data]
in
    dbo_tbRemendo
