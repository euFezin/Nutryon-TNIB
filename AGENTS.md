# Instruções para agentes — catálogo Nutryon

## Objetivo e autoridade

Este repositório contém a base de dados nutricional comercial do Nutryon. Sua tarefa aqui é pesquisar, validar, organizar e exportar dados de alimentos industrializados e suplementos comercializados no Brasil. O escopo aprovado mais recente prevalece sobre planos antigos.

Não edite o aplicativo Nutryon, sua arquitetura, seu banco IndexedDB, APIs ou código de interface. Mantenha todos os dados deste trabalho em `catalogo/`, fora do código do app. Não crie serviços online para consulta durante o uso do aplicativo.

## Escopo vigente

- A primeira versão publicada deve conter aproximadamente 100–200 produtos **verificados**. A publicação v0.2.0 contém 218 produtos verificados; a meta futura de 1.200–1.300 permanece válida e deve ser alcançada em atualizações incrementais.
- Abrangência e rastreabilidade importam mais que alcançar uma quantidade. Pesquise fabricante por fabricante e portfólio por portfólio; não selecione apenas os produtos mais populares.
- Para o Grupo Piracanjuba, priorize Wheys, bebidas proteicas e leites. Em queijos, mantenha um representante por tipo quando as diferenças forem só formato ou gramatura. Nos leites, não duplique tamanhos com a mesma composição. Deixe temporariamente fora creme de leite, leite condensado, manteiga e outros itens de menor prioridade da v1.
- Inclua também alimentos convencionais, barras e snacks proteicos e bebidas prontas quando fizer sentido para a versão reduzida.
- Censo de fabricante/linha pode permanecer aberto; deixe isso explícito no relatório. Não declare um portfólio concluído enquanto houver variantes oficiais sem reconciliação.

## Regras obrigatórias de fonte e imagem

1. Priorize páginas oficiais em HTML/texto, metadados, documentos PDF com texto selecionável, fichas técnicas e lojas oficiais. Fontes independentes só ajudam a descobrir produtos; não substituem validação nutricional oficial.
2. **Nunca** use screenshot/captura de tela, `tab.getScreenshot()` ou análise multimodal de fotografia de embalagem, galeria ou tabela. Não abra nem envie imagens individuais para interpretação por modelo.
3. Se a informação só existir em imagem, preserve a URL exata da imagem no produto e em `fontes.json`. Só use OCR local, sem modelo multimodal, sem serviço pago e sem upload. Se OCR local não estiver disponível ou não for confiável, mantenha o dado como pendente e prossiga por outra fonte oficial.
4. Não reprocesse imagens ou registros que já estejam transcritos e documentados. Preserve as URLs e evidências existentes.
5. Não invente, estime ou derive nutrientes. Não use valores de produto parecido. Registre a unidade e a base da porção exatamente como aparecem na fonte. Preencha por 100 g/ml apenas quando a fonte declarar essa base; não converta valores por porção.
6. Em divergência entre fontes ou inconsistência matemática/material na própria fonte, preserve os valores e URLs originais, classifique como `inconsistente` e exclua da publicação até resolução documentada.

## Identidade, variantes e duplicatas

Organize a pesquisa por: `Fabricante → Marca → Categoria → Linha → Produto → Variante/Sabor → Apresentação`.

- Separe sabores, fórmulas e versões nutricionalmente distintas.
- Não crie duplicatas por o mesmo produto estar em várias lojas.
- Quando a única diferença for embalagem/volume e a fórmula for a mesma, consolide na v1 conforme escopo, sem apagar informação comercial relevante já registrada.
- Preserve versões antigas como histórico somente com evidência de formulação/data; não as misture com a fórmula atual.
- Os cinco suplementos genéricos já existentes no app (WPC, WPI, WPH, albumina e hipercalórico) não são produtos comerciais e não devem ser duplicados como tais.

## Dados mínimos e status

Registre, quando disponíveis: nome exato, fabricante, marca, categoria/subcategoria, linha, variante, peso/volume, porção/unidade/medida caseira, nutrientes por porção e por 100 g/ml quando publicados, ingredientes, alergênicos, EAN, URL exata e data de verificação. Para suplementos, inclua fonte/composição proteica e outros dados oficialmente declarados.

Status permitidos:

- `verificado`: identidade do produto e dados nutricionais confirmados em fonte confiável;
- `pendente`: produto identificado, mas tabela nutricional não verificável ou incompleta;
- `inconsistente`: conflito ou informação que requer revisão;
- `descontinuado`: descontinuação sustentada por evidência;
- `não localizado`: variante candidata sem confirmação após busca documentada.

Pendentes, inconsistentes, descontinuados e não localizados não entram no JSON/CSV publicável. Não apague esses itens do inventário.

## Arquivos e manutenção

- `catalogo/produtos.json`: mestre; conserva produtos verificados e registros com outros estados.
- `catalogo/produtos_v1_publicado.json`: exportação JSON só com produtos `verificado`.
- `catalogo/tabela_v1_100.csv`: tabela v1 atual (delimitador `;`, UTF-8 com BOM). Atualize o nome/versão se a tabela passar de 100.
- `catalogo/pendencias.json`: produtos/variantes sem confirmação nutricional suficiente.
- `catalogo/fontes.json`: índice de URLs exatas, tipo de fonte, fabricante, data e notas.
- `catalogo/fabricantes.json`: inventário de fabricantes e marcas.
- `catalogo/cobertura.json`: progresso por fabricante/linha e contagens por estado.
- `catalogo/escopo_v1.md`: resumo legível do escopo, publicação e pendências.
- `catalogo/INSTRUCOES_CONTINUIDADE.md`: ponto de partida e prompt reutilizável para outra IA.

Ao mudar registros, preserve os dados confirmados sem motivo evidencial. Atualize mestre, exportações, índice de fontes, cobertura e inventário afetados na mesma tarefa. A publicação deve incluir apenas registros verificados. Registre datas como `YYYY-MM-DD`.

## Como trabalhar e comunicar

- Faça censo e mapa do portfólio primeiro; depois verifique variantes e nutrientes fabricante por fabricante.
- Registre lacunas em vez de omitir produtos identificados. A cobertura mostra identificados, verificados, pendentes, inconsistentes e descontinuados separadamente.
- Não pare na meta numérica se variantes relevantes já tiverem sido identificadas e estiverem dentro do escopo aprovado.
- O usuário prefere entregáveis concretos e completos a relatórios de progresso compostos majoritariamente por itens pendentes. Quando uma tarefa estiver em andamento, priorize concluir um lote publicável e não apresente números de identificados como se fossem verificados.
- Ao concluir, informe claramente quantos estão publicados, quantos continuam fora por pendência/inconsistência, quais arquivos foram atualizados e o que foi validado.
