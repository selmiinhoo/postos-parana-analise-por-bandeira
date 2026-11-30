// Power Query (M) — cole em Power BI Desktop > Transformar dados > Consulta em branco > Editor avançado
// Substitua o caminho abaixo pelo local onde você salvou o CSV do repositório.
let
    Fonte = Csv.Document(File.Contents("C:\\SEU_CAMINHO\\postos_por_cidade_e_bandeira.csv"), [Delimiter=";", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {{"Município", type text}, {"Bandeira", type text}, {"Quantidade", Int64.Type}}, "pt-BR"),
    LinhasValidas = Table.SelectRows(Tipos, each [Município] <> null and [Bandeira] <> null and [Quantidade] <> null and [Quantidade] >= 0)
in
    LinhasValidas
