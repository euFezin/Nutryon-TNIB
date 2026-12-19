# Contributing

Thank you for helping improve the Nutryon product catalog. Read [`AGENTS.md`](AGENTS.md) and the current scope before making changes.

- Add only products supported by traceable sources; prefer official manufacturer pages and technical documents.
- Preserve the exact source URL and verification date for each record.
- Never infer missing nutrition values or substitute data from similar products.
- Do not use screenshots or multimodal image interpretation. Preserve image URLs and leave data pending if reliable local OCR or an official textual source is unavailable.
- Keep `produtos.json`, `fontes.json`, `fabricantes.json`, `cobertura.json`, `pendencias.json`, and published exports synchronized.
- Published JSON/CSV must contain only records with status `verificado`.
- Do not modify the Nutryon application, IndexedDB, or backend as part of catalog contributions.

The project maintainer must define a data license before accepting external contributions or enabling redistribution.
