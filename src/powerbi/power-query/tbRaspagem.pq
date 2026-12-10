let
    Fonte = Sql.Databases("servidor-sql"),
    BD_Processo = Fonte{[Name="BD_Processo"]}[Data],
    dbo_tbRaspagem = BD_Processo{[Schema="dbo",Item="tbRaspagem"]}[Data],
    #"Valor Substituído" = Table.ReplaceValue(dbo_tbRaspagem,#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Raspagem"}),
    #"Valor Substituído1" = Table.ReplaceValue(#"Valor Substituído",#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Montagem_Anodo"}),
    #"Valor Substituído2" = Table.ReplaceValue(#"Valor Substituído1",#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Retirada_Anodo"}),
    #"Valor Substituído3" = Table.ReplaceValue(#"Valor Substituído2",#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Data_Deslig"}),
    #"Valor Substituído4" = Table.ReplaceValue(#"Valor Substituído3",#datetime(1900, 1, 1, 0, 0, 0),null,Replacer.ReplaceValue,{"Liberar_Aquec"})
in
    #"Valor Substituído4"
