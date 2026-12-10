let
    Fonte = Sql.Database("servidor-sql", "BD_Processo", [Query="SELECT *#(lf)  FROM [BD_Processo].[dbo].[tbStatusFornos] where Dt >= getdate() -365 and Dt < getdate()-1"])
in
    Fonte
