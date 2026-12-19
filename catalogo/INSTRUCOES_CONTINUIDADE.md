# Continuidade do catálogo Nutryon TNIB

## Instruções essenciais

Antes de editar, leia `AGENTS.md`. O trabalho é limitado à pesquisa, organização e exportação dos dados em `catalogo/`; não altere o aplicativo, IndexedDB, API ou backend.

O escopo vigente reduz a primeira publicação para um lote manejável, com a meta futura de 1.200–1.300 produtos construída incrementalmente. O censo de marcas, fabricantes, linhas e variantes deve continuar explícito como aberto até a reconciliação completa.

## Estado em 2026-12-18

A versão publicada 0.2.0 contém **218 produtos verificados**. O mestre tem **219 registros: 218 verificados e 1 inconsistente**. `pendencias.json` conserva **33 pendências Piracanjuba**, fora das exportações. O registro inconsistente é Chocolomba Gotas Bauducco 100 g e deve permanecer fora da publicação até resolução documentada.

| Fabricante | Marca | Verificados |
|---|---|---:|
| Laticínios Bela Vista S.A. | Piracanjuba / ProForce | 15 |
| BRG Suplementos Nutricionais Ltda. | Integralmédica / Darkness | 48 |
| Pandurata Alimentos Ltda. | Bauducco | 51 |
| BOLD Snacks | BOLD | 28 |
| Growth Supplements | Growth Supplements | 4 |
| Danone Ltda. | YoPRO | 4 |
| American Product LTDA | Dark Lab | 43 |
| DUX COMPANY S.A. | Dux Human Health | 25 |
| **Total publicado** | | **218** |

O lote cumulativo 0.2.0 adicionou 118 produtos ao lançamento inicial: 50 no lote anterior e 68 Dark Lab/Dux neste lote. Os 68 foram incorporados conforme confirmação de verificação do mantenedor. As fontes originais e observações permanecem nos registros; URLs oficiais do Dux também constam no índice `fontes.json`.

## Arquivos principais

- `catalogo/produtos.json` — mestre, com todos os estados.
- `catalogo/produtos_v1_publicado.json` — somente registros `verificado` (218).
- `catalogo/tabela_v1_218.csv` — exportação atual, delimitada por `;`, UTF-8 com BOM.
- `catalogo/tabela_v1_100.csv` — snapshot histórico da v0.1.0; não sobrescrever.
- `catalogo/pendencias.json` — 33 itens ainda fora da publicação.
- `catalogo/fontes.json` — índice de fontes e datas.
- `catalogo/fabricantes.json` e `catalogo/cobertura.json` — inventário e progresso.
- `catalogo/escopo_v1.md`, `README.md` e `CHANGELOG.md` — documentação da versão.

## Regras de pesquisa e manutenção

- Priorize HTML textual oficial, páginas de produto, fichas técnicas e PDFs com texto selecionável. Descoberta independente não substitui evidência nutricional oficial.
- Não use screenshots, `tab.getScreenshot()` nem interpretação multimodal de imagens. Para fonte exclusivamente visual, preserve a URL exata e use apenas OCR local confiável; se não houver leitura segura, registre pendente.
- Não reprocesse imagens nem registros já transcritos. Preserve referências e dados existentes.
- Não estime, converta ou complete nutrientes ausentes. Campos por 100 g/ml só recebem valores quando publicados diretamente nessa base.
- Separe sabores ou formulações nutricionalmente distintos. Consolide apresentações quando a diferença for somente embalagem e a composição for igual.
- Mantenha pendentes, inconsistentes, descontinuados e não localizados no inventário, fora das exportações publicadas.
- Para o Grupo Piracanjuba, priorize Wheys, bebidas proteicas e leites; consolide tamanhos equivalentes de leite e deixe itens de menor prioridade fora da v1 conforme escopo aprovado.
- Atualize mestre, fontes, fabricantes, cobertura, pendências, CSV e JSON publicado de maneira coerente. O JSON/CSV publicado só pode conter `verificado`.

## Prompt reutilizável

> Continue o projeto Nutryon TNIB a partir dos arquivos existentes. Leia `AGENTS.md` e `catalogo/INSTRUCOES_CONTINUIDADE.md` e confira o estado real antes de editar. A publicação 0.2.0 tem 218 produtos verificados; o mestre tem 219 registros, incluindo 1 inconsistente, e `pendencias.json` conserva 33 pendências Piracanjuba. O objetivo futuro de 1.200–1.300 produtos será atingido gradualmente. Faça o censo por fabricante e linha antes de declarar cobertura concluída. Priorize fontes oficiais textuais e PDFs com texto selecionável. Não use screenshots, `tab.getScreenshot()` ou análise multimodal. Para fonte apenas visual, preserve a URL e use OCR local confiável; se não for possível validar, mantenha pendente. Não estime nem derive nutrientes. Não reprocesse itens já documentados. Atualize mestre, índice de fontes, fabricantes, cobertura, pendências e exportações; publique apenas status `verificado`. Não altere o aplicativo, IndexedDB, API ou backend. Relate claramente verificados, pendentes e inconsistentes e deixe censo aberto quando houver variantes sem reconciliação.

## Verificação ao concluir cada lote

- JSON válido, IDs únicos e estados permitidos.
- Fontes e datas preservadas por registro; URLs indexadas em `fontes.json`.
- CSV e JSON publicado contêm os mesmos registros verificados.
- Cobertura e totais do mestre batem por estado e fabricante.
- Pendências e inconsistências permanecem fora da publicação.
- Nenhuma captura ou interpretação multimodal foi usada.