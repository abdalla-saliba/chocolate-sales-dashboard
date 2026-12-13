let
    Source = Excel.Workbook(File.Contents("D:\virtualbox\sample-chocolate-sales-data-1.xlsx"), null, true),
    data_Sheet = Source{[Item="data",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(data_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Sales Person", type text}, {"Product", type text}, {"Country", type text}, {"Date", type date}, {"Amount", type number}, {"Boxes", Int64.Type}, {"Order Status", type text}})
in
    #"Changed Type"
