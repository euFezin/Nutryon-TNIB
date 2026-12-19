# TNIB — Tabela Nutricional de Industrializados no Brasil

Base aberta e estruturada de alimentos industrializados e suplementos comercializados no Brasil, mantida pelo projeto **Nutryon**. O repositório reúne dados verificados em fontes oficiais, documentação de cobertura e exportações prontas para uso (JSON e CSV).

> Não contém código de aplicativo, backend ou API de consulta em tempo real — o foco é ser uma base de referência auditável e aberta para desenvolvedores, nutricionistas e entusiastas.

---

## Estado atual

A versão publicada (`v1`) inclui **218 produtos verificados** com dados nutricionais confirmados. O arquivo mestre contém **219 registros**, incluindo um produto inconsistente preservado para revisão; os 33 itens pendentes permanecem fora das exportações publicadas.

Consulte `catalogo/escopo_v1.md` para escopo e contagens. A estrutura dos arquivos e as regras de validação estão em `AGENTS.md` e `catalogo/INSTRUCOES_CONTINUIDADE.md`.

---

## Arquivos principais

* `catalogo/produtos_v1_publicado.json` — Exportação JSON apenas com produtos `verificado`.
* `catalogo/tabela_v1_218.csv` — Tabela CSV correspondente (delimitador `;`, UTF-8 com BOM).
* `catalogo/tabela_v1_100.csv` — fotografia histórica da versão inicial.
* `catalogo/produtos.json` — Catálogo mestre, incluindo registros não publicados.
* `catalogo/pendencias.json` — Produtos identificados ainda sem confirmação nutricional completa.
* `catalogo/fontes.json` — URLs documentais e datas de verificação.
* `catalogo/fabricantes.json` e `catalogo/cobertura.json` — Inventário e progresso por fabricante.

---

## Critérios de dados

* **Rastreabilidade:** cada produto publicado possui identidade comercial e dados nutricionais confirmados, fonte e data de verificação preservadas no registro.
* **Sem estimativas ou conversões:** valores ausentes não são estimados. Valores por `100 g/ml` só são preenchidos quando declarados pela fonte.
* **Deduplicação:** variantes de sabor ou formulação nutricionalmente distintas são registros separados. Diferenças apenas de tamanho/peso de embalagem com a mesma fórmula podem ser consolidadas.
* **Publicação limpa:** itens pendentes, inconsistentes, descontinuados ou não localizados ficam fora das exportações publicadas.

---

## Fontes e imagens

São priorizadas páginas e lojas oficiais, fichas técnicas e PDFs com texto selecionável. Não se utiliza interpretação multimodal de fotos ou capturas de tela. Quando a informação existe exclusivamente em imagem, a URL é preservada e o item permanece como `pendente` até haver leitura local confiável ou fonte textual confirmatória.

---

## Contribuições e atualizações

Antes de alterar dados, leia `AGENTS.md`. Toda atualização deve manter mestre, fontes, cobertura, pendências e exportações coerentes. A pesquisa é feita sistematicamente fabricante por fabricante, sem tratar uma meta numérica como conclusão do catálogo. O censo de fabricantes e linhas permanece aberto.

---

## Aviso legal (Disclaimer)

Os dados presentes neste repositório são informações factuais e públicas de rotulagem nutricional, coletadas de canais oficiais dos fabricantes com fins informativos e de pesquisa. Este projeto **não possui afiliação, patrocínio ou endosso** das marcas e empresas citadas.

Como os fabricantes podem alterar formulações e tabelas nutricionais sem aviso prévio, **sempre confira o rótulo físico da embalagem** antes do consumo ou uso em aplicações críticas. Caso encontre alguma divergência, abra uma *issue* com a URL atualizada.

---

## Licença

A licença de distribuição do dataset ainda precisa ser definida pelo mantenedor. Consulte `LICENSE` antes de reutilizar ou redistribuir os dados. As fontes de terceiros continuam sujeitas aos seus próprios direitos e termos.