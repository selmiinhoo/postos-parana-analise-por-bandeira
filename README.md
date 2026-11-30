# Análise de postos de combustível no Paraná 📊

## Por que escolhi esse tema?

Durante minha experiência na **Omega**, trabalhei com uma carteira de postos de combustível. Uma parte importante da rotina era entender onde os clientes estavam, como os postos se distribuíam entre as cidades e quais bandeiras tinham maior presença em cada região.

Resolvi transformar essa experiência em um pequeno projeto de análise de dados. A pergunta que guiou o trabalho foi simples: **como os postos de combustível se distribuem pelo Paraná, considerando município e bandeira?**

A proposta é mostrar como uma base organizada pode ajudar a enxergar padrões e apoiar análises comerciais e operacionais.



## Prévia visual do painel

A imagem abaixo resume os principais números da base e a comparação entre cidades e bandeiras.

![Painel visual — postos de combustível no Paraná](imagens/dashboard-postos-parana.svg)

A prévia foi gerada a partir dos CSVs agregados do projeto. **Não é uma captura do Power BI.** Para criar um dashboard interativo no Power BI Desktop, disponibilizei um [passo a passo com Power Query e medidas DAX](powerbi/README.md).

## O que encontrei

Na exportação utilizada, identifiquei **2.892 instalações únicas em 397 municípios do Paraná**.

Alguns exemplos que chamaram minha atenção:

- **Curitiba:** 350 postos na base; a Vibra aparece com 102.
- **Londrina:** 105 postos, dos quais 51 são classificados como Bandeira Branca.

| Município | Bandeira Branca | Ipiranga | Raízen | Vibra | Outras | Total |
|---|---:|---:|---:|---:|---:|---:|
| Curitiba | 82 | 64 | 64 | 102 | 38 | 350 |
| Londrina | 51 | 17 | 9 | 22 | 6 | 105 |

Esses números representam **a exportação analisada**, não necessariamente a situação atual de todos os postos do estado.

## Como organizei os dados

Comecei filtrando os registros do **Paraná (UF = PR)** e conferindo as instalações únicas pelo código **i-Simp**. Para a comparação entre bandeiras, utilizei o campo **Vinculação a Distribuidor**.

Depois, reuni as quantidades por município e bandeira, criando arquivos mais simples para consultar e comparar.

O repositório traz os resultados agregados, sem publicar a base completa de instalações.

## Onde entram Power BI e Power Query?

Tenho estudado **Power BI, Power Query e Python** para ampliar minhas habilidades em dados. Este projeto é um exemplo de análise que pode ser levada ao Power BI para facilitar a exploração dos resultados.

Os CSVs disponíveis aqui já permitem montar um relatório com:

- **Power Query:** importar os arquivos, conferir tipos de dados, ajustar nomes das colunas e preparar a tabela.
- **Power BI:** criar indicadores, gráficos de barras, uma matriz por município e bandeira e filtros para explorar cada região.

**Importante:** neste repositório publiquei os arquivos CSV e a análise descritiva. Não há arquivo `.pbix`, código Python ou transformação do Power Query salvos aqui; as etapas acima são sugestões para evoluir a visualização.

## Arquivos do projeto

- [Matriz de postos por município](dados/matriz_por_cidade.csv)
- [Resumo estadual por bandeira](dados/resumo_por_bandeira.csv)
- [Tabela pronta para importar no Power BI](dados/postos_por_cidade_e_bandeira.csv)

Para explorar os dados no Power BI, importe o último CSV usando **UTF-8** e separador **ponto e vírgula**. Uma boa primeira visualização é uma matriz com **Município** nas linhas, **Bandeira** nas colunas e a **soma de Quantidade** nos valores.

## O que esse projeto representa para mim

Minha experiência profissional começou em funções comerciais e de relacionamento B2B, mas sempre tive interesse em entender o que os números mostram sobre uma operação.

Esse projeto conecta um setor que conheço na prática ao que venho aprendendo em análise de dados. É um trabalho simples, mas mostra como gosto de organizar informações, fazer comparações e tirar conclusões úteis.

*Projeto de portfólio, com resultados referentes à base utilizada.*
