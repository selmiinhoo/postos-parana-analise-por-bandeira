# Postos de combustível no Paraná

Como os postos se distribuem por município e bandeira? Este projeto de portfólio foi inspirado na segmentação que eu fazia na OMEGA para organizar uma carteira de postos por cidade e bandeira.

## Resultados

A exportação analisada contém **2.892 instalações únicas em 397 municípios**. Curitiba tem 350 postos na base, com liderança da Vibra (102). Em Londrina, a Bandeira Branca soma 51 dos 105 postos.

| Município | Bandeira Branca | Ipiranga | Raízen | Vibra | Outras | Total |
|---|---:|---:|---:|---:|---:|---:|
| Curitiba | 82 | 64 | 64 | 102 | 38 | 350 |
| Londrina | 51 | 17 | 9 | 22 | 6 | 105 |

## Dados e método

Filtrei a exportação original por UF = PR e conferi a unicidade pelo código de instalação i-Simp. A bandeira corresponde ao campo Vinculação a Distribuidor. As contagens refletem a exportação usada no projeto. Os arquivos publicados neste pacote contêm somente totais agregados por município e bandeira.

- [Matriz por município](dados/matriz_por_cidade.csv)
- [Totais estaduais por bandeira](dados/resumo_por_bandeira.csv)
- [Dados para Power BI](dados/postos_por_cidade_e_bandeira.csv)

## Como explorar no Power BI

Importe o CSV de dados para Power BI como UTF-8, com separador ponto e vírgula. Em uma matriz, coloque Município nas linhas, Bandeira nas colunas e a soma de Quantidade nos valores. Adicione filtros de Município e Bandeira para comparar os recortes.
