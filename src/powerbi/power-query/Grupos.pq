let
    Fonte = Excel.Workbook(Web.Contents("https://empresa.sharepoint.com/sites/processos/Documentos Compartilhados/Grupos.xlsx"), null, true),
    Grupos_Sheet = Fonte{[Item="Grupos",Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(Grupos_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"Forno", Int64.Type}, {"Grupo", type text}, {"Sala", type text}, {"Agrup", type text}})
in
    #"Tipo Alterado"
