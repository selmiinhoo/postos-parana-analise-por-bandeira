# Como montar o painel no Power BI

Esta pasta contém uma consulta de exemplo do **Power Query (M)** e medidas de **DAX** para recriar a análise no Power BI Desktop.

1. Baixe [postos_por_cidade_e_bandeira.csv](../dados/postos_por_cidade_e_bandeira.csv).
2. Abra o Power BI Desktop e escolha **Obter dados → Texto/CSV**. Use delimitador ponto e vírgula e codificação UTF-8.
3. Em **Transformar Dados**, confira os tipos: Município e Bandeira = texto; Quantidade = número inteiro. Caso prefira, use a consulta em [consultas-power-query.m](consultas-power-query.m) e ajuste o caminho do arquivo.
4. Renomeie a tabela para `Postos`. Crie as medidas de [medidas.dax](medidas.dax) no menu **Nova medida**, uma de cada vez.
5. Insira 3 cartões: Total de Postos, Total de Municípios e Total de Bandeiras.
6. Adicione barras horizontais: `Município` no eixo e `Total de Postos` nos valores (Top 6); repita com `Bandeira` (Top 5).
7. Crie dois segmentadores para `Município` e `Bandeira` e uma matriz usando Município (linhas), Bandeira (colunas) e Total de Postos (valores).
8. Salve o arquivo `.pbix` no seu computador e, se desejar, inclua uma captura real do Power BI na pasta `imagens/`.

**Atenção:** [a imagem no README](../imagens/dashboard-postos-parana.svg) é uma prévia desenhada a partir dos dados agregados, não uma captura de tela do Power BI. O repositório ainda não contém um arquivo `.pbix`.
