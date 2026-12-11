let
    Content = File.Contents(DataFolder & "\DimDate.csv"),
    Raw = Csv.Document(Content, [Delimiter=",", Columns=2, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Raw, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers, {{"date", type date}, {"month", type text}}, "en-US")
in
    Typed
