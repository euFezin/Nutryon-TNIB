# TNIB — escopo e estado da versão 1

Atualizado em 2026-12-18. A exportação publicada da versão 0.2.0 contém **218 produtos verificados**. O mestre contém **219 registros: 218 verificados e 1 inconsistente**. `pendencias.json` preserva 33 itens identificados que não entram nas exportações.

O censo de fabricantes e linhas continua aberto; estes totais descrevem a cobertura já incluída, não a totalidade do mercado.

## Cobertura publicada

| Fabricante | Marca(s) | Verificados | Estado do censo |
|---|---|---:|---|
| Laticínios Bela Vista S.A. | Piracanjuba / ProForce | 15 | Aberto; recorte prioriza Whey e bebidas proteicas. |
| BRG Suplementos Nutricionais Ltda. | Integralmédica / Darkness | 48 | Aberto. |
| Pandurata Alimentos Ltda. | Bauducco | 51 | Aberto; 1 registro inconsistente fora da publicação. |
| BOLD Snacks | BOLD | 28 | Aberto. |
| Growth Supplements | Growth Supplements | 4 | Aberto. |
| Danone Ltda. | YoPRO | 4 | Aberto. |
| American Product LTDA | Dark Lab | 43 | Aberto. |
| DUX COMPANY S.A. | Dux Human Health | 25 | Aberto. |
| **Total publicado** | **8 fabricantes** | **218** | Apenas registros `verificado`. |

## Pendências e inconsistências

- `pendencias.json` mantém 33 itens Piracanjuba sem confirmação nutricional suficiente; não estão na publicação.
- O mestre mantém *Chocolomba Gotas 100 g* como `inconsistente`: a soma dos macronutrientes excede a porção declarada na fonte. O registro e seus valores foram preservados e excluídos da publicação.
- Os registros publicados não têm valores por 100 g/ml derivados de valores por porção. Campos não declarados permanecem nulos.

## Arquivos

- `produtos.json`: mestre, com 218 verificados e 1 inconsistente.
- `produtos_v1_publicado.json`: exatamente 218 registros verificados.
- `tabela_v1_218.csv`: exportação correspondente, separador `;`, UTF-8 com BOM.
- `tabela_v1_100.csv`: fotografia histórica da publicação inicial.
- `fontes.json`: índice de fontes e datas de consulta.
- `fabricantes.json` e `cobertura.json`: inventário e progresso; os censos continuam abertos.
- `pendencias.json`: itens identificados que ainda não estão aptos à publicação.

## Método e limites

Priorize páginas oficiais, tabelas HTML e PDFs com texto selecionável. Não use screenshots ou interpretação multimodal de imagens. Para fonte exclusivamente visual, preserve a URL e use apenas OCR local confiável; se não for possível validar o conteúdo, mantenha o item pendente. Nunca estime nem derive valores nutricionais.