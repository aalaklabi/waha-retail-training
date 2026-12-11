let
    Content = File.Contents(DataFolder & "\FactSalesLines.csv"),
    Raw = Csv.Document(Content, [Delimiter=",", Columns=9, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Raw, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers, {{"order_id", Int64.Type}, {"line_no", Int64.Type}, {"order_date", type date}, {"branch_id", Int64.Type}, {"product_id", Int64.Type}, {"quantity", Int64.Type}, {"unit_price", Currency.Type}, {"discount_amount", Currency.Type}, {"sales_before_returns", Currency.Type}}, "en-US")
in
    Typed
