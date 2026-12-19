# Changelog

Todas as mudanças notáveis na base **TNIB — Tabela Nutricional de Industrializados no Brasil** (`nutryon-tnib`) são documentadas neste arquivo.

---

## [0.2.0] - 2026-12-18

### Adicionado

* **118 novos produtos verificados** no conjunto acumulado da versão 0.2.0, elevando o total publicado de **100** para **218 produtos** (219 no arquivo mestre, preservando 1 inconsistente).
* **American Product LTDA / Dark Lab (+43 itens):**
  * *Whey Protein Concentrado* 1 kg (9 sabores: Banana, Baunilha, Chocolate, Chocolate Branco, Chocolate com Morango, Cookies e Creme, Morango, Paçoca e Doce de Leite).
  * *100% Whey* 900 g (8 sabores: Bannofe, Baunilha, Cappuccino, Chocolate, Coco, Cookies e Cream, Gelato di Latte e Morango).
  * *Isolate Protein Fuse*, porção 40 g (8 sabores: Baunilha, Brownie, Cappuccino, Morango, Cookies, Chocolate, Chocolate com Amendoim e Creme de Avelã).
  * *Dark Mass* 3 kg (5 sabores: Baunilha, Chocolate, Morango, Cookies e Chocolate branco com morango).
  * *Creatine Protein Bar* 45 g, display com 12 un. (4 sabores: Leite, Dark Chocolate, Frutas Vermelhas e Creme de Avelã).
  * *Beef Protein* 900 g (3 sabores: Tropical, Frutas Vermelhas e Cacau).
  * *Iso Whey Zero Low Carb* 900 g (3 sabores: Chocolate, Baunilha e Morango).
  * *Whey One* 900 g (3 sabores: Baunilha, Chocolate e Morango).
* **BRG Suplementos Nutricionais Ltda. (+42 itens):**
  * **Integralmédica (+30):**
    * *Protein Crisp Bar* (9 sabores: Churros com Doce de Leite, Duo Crunch, Peanut Butter, Leite com Creme de Avelã, Trufa de Avelã, Doce de Coco, Ovomaltine, Cookies and Cream e Brownie de Chocolate).
    * *Nutri Whey Protein* 900 g (4 sabores: Baunilha, Morango, Chocolate e Cookies).
    * *My Whey High Protein Shake* 250 ml (4 sabores: Coco, Banana, Morango e Chocolate).
    * *Creamass Hipercalórico com Creatina* 3 kg (4 sabores: Morango, Cookies, Baunilha e Chocolate).
    * *Iso Triple Zero* 900 g (3 sabores: Baunilha, Chocolate e Morango).
    * *My Whey* em pó 900 g (3 sabores: Shake de Baunilha, Shake de Morango e Shake de Chocolate).
    * *VO2 Whey Bar* (3 sabores: Coco, Morango e Cookies and Cream).
  * **Darkness (+12):**
    * *Darkbar Protein Bar* 90 g (8 sabores: Cookies and Cream, Chocolate Amargo com Castanhas, Peanut Butter Amendoim, Creme de Coco com Castanha, Flocos com Chocolate Chips, Morango com Chocolate Branco, Chocolate ao Leite e Creme de Avelã com Chocolate).
    * *Carnibol* (4 sabores: Blueberry 907 g, Chocolate 900 g, Baunilha 900 g e Salted Caramel 900 g).
* **DUX COMPANY S.A. / Dux Human Health (+25 itens):**
  * *Whey Protein Concentrado* 900 g (14 sabores: Banoffee, Baunilha, Butter Cookies, Cappuccino, Caramelo Salgado, Chocolate, Chocolate Branco, Coco, Cookies, Doce de Leite, Morango, Pão de Mel, Neutro e Torta de Limão).
  * *Whey Protein Isolado* 900 g (11 sabores: Baunilha, Butter Cookies, Cappuccino, Caramelo Salgado, Chocolate, Chocolate Branco, Coco, Cookies, Doce de Leite, Morango e Neutro — com aminograma completo em `outros_nutrientes`).
* **Growth Supplements (+4 itens):** *Whey Protein Concentrado* Natural 1 kg e *100% Whey Protein Concentrado* 450 g (Baunilha, Chocolate e Morango).
* **Danone Ltda. / YoPRO (+4 itens):** *Pouch 15g* Morango 160 g, *Bebida Láctea UHT 15g* Chocolate 250 g e *Iogurte Líquido 15g* 250 g (Morango e Doce de Leite) — todos com valores oficiais por `100 g`.

### Alterado / Padronizado

* Os 118 registros adicionados na versão 0.2.0 estão no padrão plano (um objeto por sabor), com IDs únicos em `kebab-case` e `outros_nutrientes` em chaves numéricas estruturadas.
* Geração de IDs padronizados para os registros da linha *Darkness* (*Darkbar* e *Carnibol*).
* Unificação das razões sociais por fabricante (`BRG Suplementos Nutricionais Ltda.`, `American Product LTDA`, `DUX COMPANY S.A.`, `Growth Supplements` e `Danone Ltda.`).
* Exportações publicadas atualizadas para 218 registros verificados; o arquivo mestre preserva 1 inconsistente e o inventário de 33 pendências anteriores.

### Validado

* Checagem matemática de massa (carboidratos + proteínas + gorduras + fibras ≤ porção) e densidade calórica (4-4-9, considerando polióis a ~2,4 kcal/g quando declarados) concluída sem divergências relevantes.
* Deduplicação por ID concluída (0 duplicatas entre os lotes).

---

## [0.1.0] - 2026-12-16

### Adicionado

* Lançamento inicial do repositório **TNIB (`nutryon-tnib`)** com **100 produtos verificados** em fontes oficiais (exportados em JSON e CSV delimitado por `;` com UTF-8 BOM).
* **Pandurata Alimentos Ltda. / Bauducco (51 itens verificados + 1 inconsistente):** torradas, wafers, cookies, Cereale, bolinhos, barrinhas, amanteigados, pão de mel, Roll, Levíssimo e Choco Biscuit. *Chocolomba Gotas 100 g* preservada apenas no arquivo mestre como `inconsistente` (soma de macros excede a porção declarada na fonte oficial).
* **BOLD Snacks (28 itens verificados):** barras *BOLD 21g*, *BOLD 14g*, *BOLD Crunch*, *BOLD Wafer*, *BOLD Tube* e *BOLD Whey 3W*.
* **Laticínios Bela Vista S.A. / Piracanjuba ProForce (15 itens verificados):** WPC 900 g, Whey Pó 450 g e bebidas lácteas proteicas de 250 ml e 1 L.
* **BRG Suplementos Nutricionais Ltda. / Integralmédica (6 itens verificados):** *Whey 100% Pure* 900 g (Baunilha, Morango, Chocolate, Coco, Cookies e Chocolate Maltado).
* Documentação estrutural inicial (`README.md`, `AGENTS.md`, `catalogo/escopo_v1.md`, `catalogo/INSTRUCOES_CONTINUIDADE.md`, `fontes.json`, `fabricantes.json`, `cobertura.json` e `pendencias.json`).