let
    Content = File.Contents(DataFolder & "\DimBranch.csv"),
    Raw = Csv.Document(Content, [Delimiter=",", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Raw, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers, {{"branch_id", Int64.Type}, {"branch_code", type text}, {"branch_name", type text}, {"opened_on", type date}}, "en-US")
in
    Typed
