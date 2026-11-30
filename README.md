# Postos de combustível no Paraná: análise por cidade e bandeira

Quando trabalhei na **Omega**, acompanhava uma carteira de postos de combustível. Conhecer as cidades atendidas e as bandeiras dos postos ajudava a entender melhor a carteira e a organizar o trabalho.

Voltei a esse assunto para exercitar algo que venho estudando: análise de dados. Peguei uma exportação de postos do Paraná e procurei responder duas perguntas: **onde estão concentrados os postos e como as bandeiras se distribuem entre os municípios?**

A ideia não foi fazer um estudo complexo, e sim pegar uma base, organizar os números e apresentar comparações que façam sentido.

## Uma visão geral

![Painel com indicadores de postos por município e bandeira](imagens/dashboard-postos-parana.svg)

*Prévia visual montada a partir dos CSVs do projeto. Não é uma captura de tela do Power BI.*

Na base analisada, encontrei **2.892 instalações únicas em 397 municípios**.

Curitiba aparece com **350 postos**, sendo **102 da Vibra**. Em Londrina, são **105 registros**, dos quais **51 são de Bandeira Branca**. Esses recortes ajudam a perceber como o perfil dos postos muda de uma cidade para outra.

| Município | Bandeira Branca | Ipiranga | Raízen | Vibra | Outras | Total |
|---|---:|---:|---:|---:|---:|---:|
| Curitiba | 82 | 64 | 64 | 102 | 38 | 350 |
| Londrina | 51 | 17 | 9 | 22 | 6 | 105 |

Os números são da **exportação utilizada neste projeto**; não representam necessariamente a quantidade atual de postos.

## O que fiz com os dados

Filtrei os registros do Paraná (UF = PR) e conferi as instalações pelo código **i-Simp** para evitar contagens duplicadas. Para separar os postos por bandeira, usei a coluna **Vinculação a Distribuidor**.

Depois organizei as quantidades por município e bandeira. Neste repositório deixei as tabelas agregadas, sem expor a lista completa de instalações.

Tenho estudado **Power BI, Power Query e Python**, e quis aproveitar um tema que conheço do trabalho para praticar o raciocínio por trás de uma análise: conferir a base, comparar grupos e entender o que os números mostram.

## Arquivos para explorar

- [Dados organizados por município e bandeira](dados/postos_por_cidade_e_bandeira.csv) — tabela para importar no Power BI
- [Matriz por município](dados/matriz_por_cidade.csv) — comparação entre cidades e bandeiras
- [Resumo por bandeira](dados/resumo_por_bandeira.csv) — totais estaduais
- [Consulta de exemplo em Power Query (M)](powerbi/consultas-power-query.m) — tratamento dos campos
- [Medidas DAX](powerbi/medidas.dax) — indicadores para o Power BI
- [Passo a passo do Power BI](powerbi/README.md) — como montar os cartões, gráficos e filtros

Os CSVs usam **ponto e vírgula** como separador e codificação **UTF-8**.

O painel mostrado acima é uma prévia estática. **Ainda não publiquei um arquivo `.pbix`**; deixei os arquivos de Power Query e DAX para ajudar a reproduzir a análise no Power BI Desktop. O projeto também não contém um script Python, embora Python faça parte dos meus estudos.

## Por que quis compartilhar

Trabalhar com dados de um setor que já fez parte da minha rotina deixou o exercício mais interessante. É diferente de analisar números sem conhecer o contexto: algumas comparações já despertam perguntas sobre cobertura, perfil dos postos e distribuição regional.

Quero seguir desenvolvendo esse tipo de habilidade e aplicá-la em **dados, processos e operações**, aproveitando a experiência que já construí no mercado B2B.
