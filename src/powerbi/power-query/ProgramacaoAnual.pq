let
    Fonte = Excel.Workbook(Web.Contents("https://empresa.sharepoint.com/sites/processos/Documentos Compartilhados/Grupos.xlsx"), null, true),
    ProgramacaoAnual_Sheet = Fonte{[Item="ProgramacaoAnual",Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(ProgramacaoAnual_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"Data", type date}, {"Dia", Int64.Type}, {"Mês", Int64.Type}, {"Ano", Int64.Type}, {"Qtd", Int64.Type}})
in
    #"Tipo Alterado"
