# Nutryon v1 — Catálogo confirmado

Atualizado em 2026-12-16. A primeira versão contém **100 produtos verificados**, organizados no CSV para consulta e preservados em JSON como dataset mestre. O censo dos portfólios permanece aberto; esta versão não pretende representar todos os produtos existentes no mercado.

## Cobertura publicada

| Fabricante | Marcas | Verificados | Observação |
|---|---|---:|---|
| Laticínios Bela Vista S.A. | Piracanjuba / ProForce | 15 | Wheys e bebidas proteicas do escopo priorizado. |
| BRG Suplementos Nutricionais Ltda. | Integralmédica | 6 | Sabores identificados da linha Whey 100% Pure. |
| Pandurata Alimentos Ltda. | Bauducco | 51 | Biscoitos, torradas, Cereale, bolinhos e snacks. Há 1 registro inconsistente preservado no mestre, fora da tabela publicada. |
| BOLD Snacks | BOLD | 28 | Whey 3W, barras, wafer proteico e tubos proteicos. |
| **Total publicado** | **4 fabricantes** | **100** | Apenas registros com informações nutricionais confirmadas em fonte oficial textual. |

## Pendências e inconsistências

- `pendencias.json` mantém 33 itens Piracanjuba sem tabela nutricional verificável; não estão incluídos no CSV publicado.
- O mestre mantém a Chocolomba Gotas 100 g com status **inconsistente**. A própria tabela oficial informa nutrientes que, somados, ultrapassam o peso da porção declarada de 60 g. O registro, sua URL e os valores originais foram preservados, mas o produto foi excluído dos 100 verificados.
- Produtos sem porção numérica inequívoca ou com informação incompleta continuam fora da tabela confirmada; não há valores estimados.

## Arquivos de dados

- `produtos.json`: mestre estruturado; inclui 100 verificados e o registro inconsistente preservado.
- `produtos_v1_publicado.json`: pacote JSON com exatamente 100 itens verificados, sem pendências ou inconsistências.
- `tabela_v1_100.csv`: exportação de 100 registros verificados, com URL e data por produto. Abre em planilhas com separador `;`.
- `fontes.json`: índice das fontes documentais e datas de consulta.
- `fabricantes.json`: inventário de fabricantes e marcas pesquisadas.
- `cobertura.json`: contagens por fabricante e estado de pesquisa.
- `pendencias.json`: itens identificados que ainda não podem ser publicados como verificados.

Os dados por 100 g/ml são preenchidos somente quando declarados pela fonte. Quando uma fonte disponibiliza apenas valores por porção, o catálogo conserva a porção original e deixa os valores por 100 g/ml vazios, sem conversões calculadas.

## Método e limites

A coleta usa texto de páginas oficiais, tabelas HTML e documentos PDF com texto selecionável. Nenhuma captura de tela ou interpretação multimodal de imagem foi usada nesta etapa. Se um dado existir apenas em imagem, a URL deve ser preservada e a informação continua pendente até leitura local por OCR confiável ou confirmação textual oficial.
