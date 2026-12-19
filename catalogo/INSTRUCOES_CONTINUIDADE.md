# Continuidade do catálogo Nutryon — guia para outra IA

## Leia isto antes de editar

Leia `AGENTS.md` na raiz e este arquivo. O dataset está em `catalogo/`. Este projeto é exclusivamente de pesquisa e organização de dados; não mexa no app Nutryon nem no IndexedDB.

## Decisões acumuladas do usuário

O pedido original estabeleceu um catálogo brasileiro amplo e rastreável, com varredura completa por fabricante, marca, categoria, linha, produto, sabor/variante e apresentação. O objetivo futuro continua sendo chegar a aproximadamente 1.200–1.300 produtos, mas incrementalmente.

Depois, o usuário reduziu a primeira versão por limite de cota: publicar aproximadamente 100–200 produtos verificados, priorizando relevância e confiabilidade. Para o Grupo Piracanjuba, priorizar Wheys, bebidas proteicas e leites; consolidar queijos equivalentes por tipo e leites que diferem apenas no volume/gramatura; não priorizar creme de leite, leite condensado, manteiga e afins na v1. Registros existentes devem ser preservados.

O usuário proibiu análise multimodal de embalagens, imagens de produto e tabelas nutricionais. Não usar screenshots, `tab.getScreenshot()` ou procedimento equivalente. Preferir HTML/texto e PDFs com texto selecionável. OCR só local, sem serviço externo pago nem upload; se falhar ou não houver OCR, preservar URL e registrar pendência. Não reprocessar registros/imagens já documentados.

Não estimar nutrientes, completar lacunas com dados de produtos parecidos ou confirmar com base em alegações genéricas. Fonte oficial exata e data de consulta devem acompanhar cada produto. Divergência permanece inconsistente até resolver. Pendências e inconsistências não entram na versão publicada.

## Universo de pesquisa originalmente solicitado

A redução de v1 é uma priorização temporal; ela não cancela a meta futura de abrangência. Ao expandir, considere estas famílias:

- **Alimentos convencionais:** snacks e salgadinhos; batatas; biscoitos doces, recheados, cookies, crackers; cereais e granolas; barras de cereais; bolos, brownies, panetones e confeitaria embalada; chocolates, bombons, wafers, balas e sobremesas; pães/torradas; bebidas lácteas e achocolatados; massas instantâneas e outros alimentos embalados.
- **Suplementos:** WPC, WPI, WPH, blends, albumina, hipercalóricos, proteínas vegetais, caseína e outras proteínas; pré-treinos quando houver interesse nutricional e dados oficiais. Para cada linha, mapear sabores e apresentações.
- **Alimentos posicionados como proteicos:** barras, cookies, brownies/bolos, bebidas prontas, iogurtes/bebidas lácteas, sobremesas, chocolates e snacks proteicos. Classificar como alimento proteico quando aplicável; não os misturar automaticamente com proteína em pó.
- **Fabricantes/marcas prioritárias para expansão e descoberta:** Growth Supplements, Max Titanium/Supley, Integralmédica/BRG, Dux, Nutrata, Black Skull, Probiótica, Vitafor, Adaptogen, Bold, +Mu, YoPRO, Piracanjuba/ProForce, Nestlé, PepsiCo, Mondelēz, Bauducco/Pandurata, M. Dias Branco e marcas do grupo, Danone, Parmalat e outros fabricantes relevantes descobertos durante o censo. Confirme grupos e marcas em fontes oficiais, e amplie a lista; não se limite a esses nomes. `PLANEJAMENTO_CATALOGO.md` conserva o mapa inicial mais extenso de fabricantes.

## Estado do trabalho em 2026-12-16

Há uma v1 concreta com **100 produtos verificados**, distribuídos assim:

| Fabricante | Registros verificados publicados |
|---|---:|
| Laticínios Bela Vista S.A. / Piracanjuba | 15 |
| BRG Suplementos Nutricionais Ltda. / Integralmédica | 6 |
| Pandurata Alimentos Ltda. / Bauducco | 51 |
| BOLD Snacks / BOLD | 28 |
| **Total publicado** | **100** |

O mestre (`produtos.json`) tem 101 linhas: 100 verificadas e 1 inconsistente. A inconsistente é Chocolomba Gotas Bauducco 100 g; a tabela oficial informa macronutrientes que somam mais que os 60 g da porção declarada. O registro original e suas fontes foram preservados; não publicar até esclarecer com fonte oficial.

`pendencias.json` contém 33 itens Piracanjuba. Eles não fazem parte da publicação v1 e não devem ser descritos como confirmados. O censo dos portfólios de todos os fabricantes está aberto, inclusive das linhas Bauducco/BOLD/Integralmédica; os totais publicados não equivalem a censo concluído.

## Arquivos atuais

- `catalogo/produtos.json` — mestre de produtos, 100 verificados + 1 inconsistente.
- `catalogo/produtos_v1_publicado.json` — JSON publicável com exatamente 100 verificados.
- `catalogo/tabela_v1_100.csv` — CSV correspondente, delimitador `;`, UTF-8 com BOM; 100 linhas de dados + cabeçalho.
- `catalogo/pendencias.json` — 33 pendências Piracanjuba preservadas.
- `catalogo/fontes.json` — índice de fontes, URLs de produtos e imagens documentais preservadas.
- `catalogo/fabricantes.json` — inventário de quatro fabricantes/grupos atualmente representados.
- `catalogo/cobertura.json` — contagens e progresso por fabricante.
- `catalogo/escopo_v1.md` — resumo legível da versão atual.
- `PLANEJAMENTO_CATALOGO.md` — mapa inicial de fabricantes/categorias; é plano histórico, não deve sobrepor o escopo v1 revisado.

O JSON mestre já foi conferido: IDs únicos, 100 `verificado`, 1 `inconsistente`; a exportação publicável tem somente status `verificado`. Toda URL citada por produto publicado deve constar também no índice `fontes.json`.

## Próximo trabalho recomendado

Continue ampliando o catálogo para a faixa aprovada de 100–200 itens, sem perder o foco em cobertura e qualidade. Priorize completar lotes coerentes de fabricantes/linhas: avançar especialmente em produtos proteicos e categorias relevantes; resolver as 33 pendências Piracanjuba quando houver fontes oficiais textuais alternativas; mapear sistematicamente fabricantes adicionais e variantes. Não escolha candidatos aleatoriamente apenas para alcançar 200.

Para cada fabricante, primeiro consulte catálogo oficial e construa a árvore de categorias/linhas/variantes. Registre a cobertura e as variantes sem tabela como pendentes. Depois confirme os dados nutricionais em fontes oficiais textuais. Um fabricante/linha só pode ser declarado concluído quando as variantes identificadas estiverem verificadas, classificadas como pendentes/inconsistentes/descontinuadas ou documentadas como não localizadas, sem omissões silenciosas.

O usuário não quer atualizações intermediárias que apresentem grandes totais de candidatos com poucos verificados. Entregue um lote completo publicável e só então reporte o resultado com números claros por estado. Não diga que todo o catálogo ou uma linha está completa enquanto houver pendências em aberto.

## Prompt reutilizável para iniciar a próxima sessão

> Continue o projeto Nutryon a partir dos arquivos existentes. Leia `AGENTS.md` e `catalogo/INSTRUCOES_CONTINUIDADE.md`; confira o estado real dos arquivos antes de pesquisar ou editar. A versão publicada atual tem 100 produtos verificados, e o mestre preserva 1 registro inconsistente e 33 pendências Piracanjuba. Não reprocese registros já documentados e não altere dados confirmados sem evidência. Amplie o catálogo em direção a 100–200 produtos verificados por lotes coerentes, começando por mapear integralmente o fabricante/linha que for trabalhar antes de coletar nutrientes. Use apenas dados nutricionais rastreáveis, priorizando fontes oficiais textuais e PDFs com texto selecionável. Não use screenshots, captura de tela, `tab.getScreenshot()` nem interpretação multimodal de imagem. Para fonte exclusivamente visual, faça OCR local sem serviço pago ou upload; se não houver leitura confiável, preserve a URL e mantenha pendente. Não estime, converta ou substitua valores. Atualize `produtos.json`, `fontes.json`, `fabricantes.json`, `cobertura.json` e pendências conforme necessário; regenere CSV e `produtos_v1_publicado.json` apenas com os registros `verificado`. Não modifique código, arquitetura ou IndexedDB do Nutryon. Conclua um lote publicável antes de relatar progresso e informe separadamente verificados, pendentes e inconsistentes.

## Verificação de saída para cada lote

- Os arquivos JSON são válidos e as IDs permanecem únicas.
- Cada registro verificado tem nome, estado de pesquisa, fonte exata e data.
- Porções e unidades batem com a fonte; nenhum valor foi calculado ou copiado de similar.
- `produtos_v1_publicado.json` só contém `verificado`.
- CSV, mestre, índice de fontes e cobertura concordam em contagem e status.
- Produtos pendentes/inconsistentes são preservados, mas não publicados.
- Nenhuma ferramenta de screenshot/imagem multimodal foi usada.
