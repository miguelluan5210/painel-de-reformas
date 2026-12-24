let
    Fonte = Sql.Database("servidor-sql", "BD_Processo", [Query="SELECT [Forno], [Dt], [VPlaca], [Ferro], [Producao], [Ligada]#(lf)  FROM [BD_Processo].[dbo].[tbStatusFornos] where Dt >= getdate() -365 and Dt < getdate()-1"])
in
    Fonte
