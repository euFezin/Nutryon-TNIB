# Nutryon DB — Catálogo nutricional

Base estruturada de produtos industrializados e suplementos comercializados no Brasil para apoiar o aplicativo Nutryon. O repositório contém dados de pesquisa, documentação de cobertura e exportações; não contém o aplicativo, backend ou integração de consulta em tempo real.

## Estado atual

A versão publicada do catálogo inclui 100 produtos com dados nutricionais verificados em fontes oficiais. O mestre preserva também itens pendentes e um registro inconsistente para revisão; esses registros não fazem parte da exportação publicada.

Consulte [`catalogo/escopo_v1.md`](catalogo/escopo_v1.md) para escopo e contagens. A estrutura dos arquivos e as regras de validação estão em [`AGENTS.md`](AGENTS.md) e [`catalogo/INSTRUCOES_CONTINUIDADE.md`](catalogo/INSTRUCOES_CONTINUIDADE.md).

## Arquivos principais

- [`catalogo/produtos_v1_publicado.json`](catalogo/produtos_v1_publicado.json): exportação JSON apenas com produtos verificados.
- [`catalogo/tabela_v1_100.csv`](catalogo/tabela_v1_100.csv): tabela CSV correspondente, delimitada por ponto e vírgula.
- [`catalogo/produtos.json`](catalogo/produtos.json): catálogo mestre, incluindo estados de pesquisa não publicados.
- [`catalogo/pendencias.json`](catalogo/pendencias.json): produtos identificados ainda sem confirmação nutricional suficiente.
- [`catalogo/fontes.json`](catalogo/fontes.json): URLs documentais e datas de verificação.
- [`catalogo/fabricantes.json`](catalogo/fabricantes.json) e [`catalogo/cobertura.json`](catalogo/cobertura.json): inventário e progresso de pesquisa.

## Critérios de dados

Cada produto publicado deve ter identidade comercial e informação nutricional confirmadas por fonte confiável, URL exata e data de verificação. Valores ausentes não são estimados. Valores por 100 g/ml só são registrados quando declarados pela fonte; não são calculados a partir da porção.

Variantes de sabor ou formulação nutricionalmente distintas são registros separados. Diferenças apenas de tamanho de embalagem podem ser consolidadas conforme o escopo. Itens pendentes, inconsistentes, descontinuados ou não localizados não entram nas exportações publicadas.

## Fontes e imagens

São priorizadas páginas e lojas oficiais, fichas técnicas e PDFs com texto selecionável. Não se usa interpretação multimodal de fotos ou capturas de tela. Quando uma informação existe apenas em imagem, a URL é preservada; OCR local só pode ser usado quando disponível e confiável. Caso contrário, o dado permanece pendente.

## Contribuições e atualizações

Antes de alterar dados, leia [`AGENTS.md`](AGENTS.md). Atualizações devem manter mestre, fontes, cobertura, pendências e exportações coerentes. Pesquise portfólios sistematicamente, fabricante por fabricante, sem tratar uma meta numérica como conclusão do censo.

## Licença

A licença de distribuição do dataset ainda precisa ser definida pelo mantenedor. Consulte [`LICENSE`](LICENSE) antes de reutilizar ou redistribuir dados. As fontes de terceiros continuam sujeitas aos seus próprios direitos e termos.
