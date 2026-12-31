# A Lamp for the Drowned: art bible

Status: em construção com o owner (passo 1 da ordem de construção, `game-brief.md` §12).
Cada seção só é preenchida depois da escolha do owner. Regras gerais de desenho: skill
`pixel-art-16x16`; este arquivo fixa o que é específico deste jogo e vence a skill onde
divergir.

| # | Item | Estado |
|---|---|---|
| 0 | Projeção (skill §1.1): razão topo/frente de objetos; tiles em rpg oblique 1:1 | **decidido: topo 1/2** |
| 1 | Paleta fixa + variações entardecer/noite/amanhecer + teste de contraste | **decidido: A, Ardósia e Âmbar** |
| 2 | Direção da luz e regras de sombreamento (facho como luz principal à noite) | **decidido: facho como luz direcional** |
| 3 | Proporções do faroleiro (16x16, canvas 24x24, 4 direções) + lista de clipes | **decidido: faroleiro v2 + 47 frames** |
| 4 | Estilo dos afogados e do farol | afogados: **decidido: folha `drowned4`** (capuz e mulher com algas + spawn saindo da água; faltam 2 tipos); farol: **decidido: opção A, listrado** |

## 0. Projeção (owner, 2026-11-25: topo 1/2)

- **Chão, tiles e falésia: rpg oblique 1:1** na grade 16x16 (topo e frente empilhados, 1 unidade
  de altura = 16 px de frente).
- **Objetos e props: topo = 1/2 da largura.** Caixote de 16 de largura: topo 8 linhas (contorno +
  tampa + aresta) sobre frente de ~12. Barril de 12: tampa-elipse de 6 linhas. Farol de 32 de
  largura: topo de 16 px (1 tile). **Todo prop usa essa mesma razão.**
- Personagens (faroleiro, afogados) são chibi de frente/3 direções, sem razão de topo.
- Topo = faixa mais clara; frente vertical = mais escura; aresta topo/frente = 1 linha escura.
- Linhas inclinadas só 1:1 ou 2:1. Sombra projetada (skill §7, ref 03 passo 8): forma própria no
  chão saindo do contato para baixo-direita, 2-3 linhas, ponta arredondada, cor `#6a5040` sobre areia
  (mais escura e saturada que o chão); mesmo estilo em todos os props.
- Prévia aprovada: `design/art/bible/projection.aseprite` (painel do meio);
  `production/qa/evidence/art-bible/projection-*.png`. Refs: skill §1.1, cyangmou 29/30/32.

## 1. Paleta (owner, 2026-11-25: A, Ardósia e Âmbar)

Arquivo: `assets/palette/a-lamp.gpl` (37 cores; o owner liberou acrescentar cores que façam sentido, registrando aqui; nada fora dela, conferir com
`get_color_stats`). Fonte da prévia: `design/art/bible/palette-a.aseprite`; evidência em
`production/qa/evidence/art-bible/palette-a-*.png` (aprovada pelo pixel-art-reviewer, rodada 6).

| Rampa | Cores |
|---|---|
| Contorno | `#241a1e` (escuro quente, nunca preto) |
| Noite / ardósia | `#0e1424` `#1b2438` `#2a3652` `#3e4f6e` `#5a6f8c` `#8296ad` |
| Pedra | `#555a70` `#7d8296` |
| Areia | `#6a5040` `#a0805a` `#d6bc8e` |
| Grama | `#3d4a3a` `#5f6e48` `#8a9a5a` |
| Terra (barranco) | `#4a2e26` `#84512e` `#b0723a`; noite `#0e1424` `#242b40` `#2a3652` |
| Madeira | `#4a2e26` `#74463a` `#a06a4a` |
| Ferrugem | `#7a2e2a` `#a8452f` `#d0603c` |
| Lâmpada (âmbar) | `#a8641e` `#e0912e` `#f2b545` `#fbe39b` |
| Creme | `#e9dfc6` |
| Pele | `#c98c6c` `#e8b796` |
| Afogado | `#6f9a96` `#a9cbc2` |
| Rosa / roxo (céu) | `#c9868a` `#e8b3a8` `#4a2e4a` |

### Fases (troca de paleta, só cores da tabela acima)

| Papel | Entardecer | Noite | Amanhecer |
|---|---|---|---|
| Céu topo / meio / horizonte | `#4a2e4a` `#c9868a` `#f2b545` | `#0e1424` `#1b2438` `#2a3652` | `#8296ad` `#c9868a` `#e8b3a8` |
| Mar fundo / horizonte / onda | `#3e4f6e` `#a06a4a` `#f2b545` | `#0e1424` `#1b2438` `#2a3652` | `#3e4f6e` `#5a6f8c` `#e9dfc6` |
| Areia / areia molhada / sombra na areia | `#d6bc8e` `#a0805a` `#6a5040` | `#555a70` `#3e4f6e` `#2a3652` | `#d6bc8e` `#a0805a` `#6a5040` |
| Folhagem base / luz / sombra | `#3d4a3a` `#5f6e48` `#2a3652` | `#2b3a2f` `#3d4a3a` `#1b2438` | como entardecer |
| Pedra borda / base / sombra | `#a0805a` `#555a70` `#3e4f6e` | `#555a70` `#1b2438` `#0e1424` | `#8296ad` `#555a70` `#3e4f6e` |
| Parede do farol luz / base / sombra | `#e9dfc6` `#e8b3a8` `#c9868a` | `#5a6f8c` `#3e4f6e` `#2a3652` | `#e9dfc6` `#e8b3a8` `#5a6f8c` |
| Faixa e porta do farol | `#a8452f` `#7a2e2a` / `#a06a4a` `#74463a` | `#74463a` `#4a2e26` / `#a06a4a` `#74463a` | como entardecer |
| Lado sombra da ilhota (borda) | `#5a6f8c` | `#2a3652` | `#5a6f8c` |
| Facho: fora / meio / núcleo | — | `#a8641e` `#e0912e` `#fbe39b` | — |
| Lua, luar, estrelas | sol `#fbe39b` | lua `#8296ad`, estrelas `#5a6f8c` | sol `#fbe39b` |
| Faroleiro casaco / sombra | `#a8452f` `#7a2e2a` | `#d0603c` `#a8452f` | `#a8452f` `#7a2e2a` |
| Faroleiro boné | `#74463a` | `#74463a` | `#74463a` |
| Faroleiro cabelo e calça | `#2a3652` | `#3e4f6e` | `#2a3652` |
| Faroleiro pele | `#e8b796` `#c98c6c` | igual | igual |
| Contorno de luar do faroleiro (lado esq. + topo do boné) | — | `#8296ad` | — |
| Afogado (só à noite) cabeça no facho / corpo fora | — | `#a9cbc2` `#6f9a96` / `#6f9a96` `#2a3652` | — |

### Regras de valor e contraste (medido, fórmula WCAG)
- À noite ilhota e mar ficam próximos (1.5:1); só o que é quente salta. A ilhota sempre tem borda
  clara de 1 px no topo (lado da luz) e só uma borda tom-de-mar no lado de sombra.
- Faroleiro × chão: de dia casaco 3.2, pele 1.0, contorno 9.2 (o contorno e o boné carregam a
  cabeça: **nunca afinar o contorno**); à noite casaco 3.1, pele 6.7, contorno de luar 4.0.
- Troca consciente: à noite o casaco fica um passo mais claro (≥ 3:1), então é a segunda mancha
  quente fora do facho. O facho continua sendo a única luz forte.
- Afogado: cabeça no facho 8.9:1 contra o mar; corpo fora do facho escuro (some sem luz).

## 2. Luz e sombreamento (owner, 2026-11-25: facho como luz direcional)

Prévia aprovada: `design/art/bible/light-options.aseprite` (painel do meio);
`production/qa/evidence/art-bible/light-options-*.png`. **Este jogo tem duas direções de luz** (decisão
do owner, diverge da skill §4 "uma direção por jogo"; o art bible vence).

1. **Luz fixa (dia, entardecer, amanhecer, e à noite fora do facho): cima-esquerda.** Topo claro,
   luz à esquerda, sombra à direita; sombra projetada para baixo-direita (§0).
2. **Noite fora do facho:** props na paleta noturna fria (rampa ardósia, detalhe mantido); faroleiro
   legível (cores noturnas da §1 + contorno de luar de 1 px à esquerda e no topo do boné).
3. **Dentro do facho o facho é a luz.** O objeto usa as cores de dia e é sombreado **a partir do lado
   do farol**: plano iluminado de 2-3 px no lado do farol (1 tom acima da base), sombra do lado oposto,
   realce da tampa/topo no canto voltado ao farol, e **borda contínua de 1 px `#fbe39b`** na aresta
   interna voltada ao farol. Sombra projetada **oposta ao farol**, 1 tom só (`#6a5040` sobre o chão
   iluminado).
4. **Chão no facho:** 3 faixas `#a8641e` / `#e0912e` / núcleo `#fbe39b`, degraus 2:1; o facho termina em
   degraus antes da face da falésia (outro plano). Forma final do facho: 8 ângulos desenhados (brief §10).

**Custo assumido (owner):** cada sprite que pode estar no facho precisa da variante "iluminado pelo
facho" para o lado de onde o facho vem. Como o farol é fixo, **props parados têm um lado só** (definido
pela posição em relação ao farol): 1 variante extra. Personagens e objetos que se movem (faroleiro,
afogados, tambor carregado) precisam dos dois lados: "facho pela direita" = sombreado espelhado + borda
à direita; "facho pela esquerda" = sombreado de dia + borda à esquerda.

Notas do revisor para a arte final: a borda creme pode ser interrompida 1 px nos frisos para não virar
"neon"; bujão e metais dentro do facho em tom quente.

## 3. Faroleiro (owner, 2026-11-25: faroleiro do painel de luz)

Sprite base: `design/art/bible/keeper-v2.aseprite` (frente, perfil direito, costas; esquerda =
perfil espelhado no motor). Evidência: `production/qa/evidence/art-bible/keeper-v2-*.png`
(pixel-art-reviewer APROVADO rodada 3, depois editado à mão pelo owner). **É o modelo: não
alterar sem o owner.**

- 16 px de altura × 12 de largura, canvas 24x24, pés na última linha.
- Boné marrom `#74463a` com aba em linha de contorno; cabelo curto `#2a3652` aparecendo sob o
  boné nas 3 vistas; orelhas para fora na altura dos olhos (pele sombra); olhos 1x2; pescoço
  pele sombra; casaco ferrugem com linhas de braço e mãos; calça azul-marinho, 2 linhas de perna.
- Cores por fase: tabela da §1. À noite: contorno de luar (§1, §2). No facho: variante da §2,
  dos dois lados (troca de paleta + borda, não conta como frame novo).

### Clipes (owner: ~47 frames; adicionar frames sempre que um clipe não ficar bom)

| Clipe | Frames | Direções | Total |
|---|---|---|---|
| parado (respirar) | 2 | baixo, direita, cima | 6 |
| andar | 4 | 3 | 12 |
| andar carregando tambor | 4 | 3 | 12 |
| mirar o facho (manivela) | 3 | cima (de costas) | 3 |
| acender / dar corda (ritual) | 4 | cima | 4 |
| interagir: limpar lente, diário, rádio | 2 cada | baixo | 6 |
| pescar (lançar, esperar) | 4 | direita | 4 |
| **total** | | | **~47** |

Notas do revisor para os clipes: no perfil, braço e pernas precisam ser separados ao animar
andar e carregar; andar = passo + balanço do corpo de 1 px (skill §10).

## 4. Afogados e farol

### Afogados (owner, 2026-12-01: folha `drowned4`)

Folha base: `design/art/bible/drowned4.aseprite`; evidência `production/qa/evidence/art-bible/drowned4-*.png`
(pixel-art-reviewer APROVADA, rodada 5). Lotes anteriores (`drowned-*`, `drowned2-*`, `drowned3-*`) ficam só
como histórico.

- **Mesma construção do faroleiro:** 16 px de altura × 12 de largura no canvas 24x24, cabeça de ~10 linhas,
  olhos 1x2 uma linha mais baixos (cabeça caída), contorno `#241a1e`, mãos dos lados, pés descalços.
- **Tipos desenhados:** vulto de capuz (rosto pálido dentro do capuz, barra encharcada) e mulher (cabelo
  escuro comprido em duas mechas, túnica longa). O brief §10 pede 4 tipos: faltam 2.
- **Alga é a marca comum:** sobre a cabeça, com pontas de 1 px para fora da silhueta e um fio no corpo;
  fica no mesmo lugar do spawn até a figura final. A figura final pinga (pixels de poça ao lado dos pés).
- **Spawn (saindo da água):** ondulação → cabeça subindo → forma de água sem rosto, com água pela cintura →
  figura revelada no mesmo lugar → figura final. Os 3 primeiros quadros são comuns a todos os tipos. A forma
  de água e a poça não têm contorno embaixo.
- **Cores:** noite: pano/corpo `#5a6f8c` `#3e4f6e`, rosto e pele `#6f9a96`, cabelo `#1b2438`, alga `#3d4a3a`
  `#5f6e48`. No facho: pano `#6f9a96` `#3e4f6e`, pele `#a9cbc2`, alga `#5f6e48` com 1 brilho `#fbe39b`, borda
  `#fbe39b` no lado do farol (interrompida onde há alga), faixa de sombra `#6a5040` do lado oposto.
  A sombra noturna `#3e4f6e` substitui o `#2a3652` da tabela §1 (igual ao fundo, deixava o corpo oco).
- **Pendente:** quadro intermediário entre a revelação e a figura final; mulher de perfil no facho; os outros
  2 tipos; teste em jogo e sobre o núcleo do facho quando existirem tiles.

### Farol (owner, 2026-12-01: opção A, listrado)

Sprite base: `design/art/bible/lighthouse-a.aseprite` (32x64; dia à esquerda, noite com a lâmpada acesa à
direita); evidência `production/qa/evidence/art-bible/lighthouse-a-*.png` e `lighthouse-scale-*.png`
(pixel-art-reviewer APROVADO, rodada 4). `lighthouse-b` (pedra) e `lighthouse-c` (com casinha) ficam só como
histórico; a casinha não cabe em 32x64 na escala do faroleiro.

- **Forma:** torre creme que alarga para baixo (16 → 18 → 20 px), 2 faixas ferrugem com curva de 1 px,
  galeria redonda de pedra (elipse com piso em meia-lua, grade de postes que acompanha a curva), sala da
  lanterna com 3 vidros (3|4|3), telhado ferrugem com a borda de baixo curva, base de pedra em degrau redondo.
- **Porta:** interior 8x14 com topo arredondado, 5 px claros + 3 escuros, na altura do faroleiro (16 px). É o
  alvo dos afogados: a faixa de baixo abre em volta dela.
- **Cilindro:** 3 tons verticais (luz | base | sombra), luz de cima-esquerda; frentes da galeria e da base
  mais escuras no terço direito.
- **Lâmpada:** apagada de dia (lente creme/pedra); à noite vidros `#e0912e` `#a8641e` com núcleo `#fbe39b`,
  única luz forte fora do facho.
- **Pendente:** sombra projetada como sprite separado na camada do chão (com os tiles da ilha); teste em jogo
  sobre a ilha e com o facho saindo da lanterna; conferir a porta noturna (2ª mancha quente) contra o facho.

## Change log
- 2026-11-25: arquivo criado. Opções de paleta A (32), B (32), C (27) APROVADAS pelo pixel-art-reviewer (A na rodada 6, C na 7, B na 10); B e C desviam do "azul noite/ardósia" do brief §10 (decisão do owner). Aguardando escolha.
- 2026-11-25: skill atualizada (§1.1 projeção, §13 VFX, §14 UI); item 0 (projeção) adicionado. Opções 4:3 dimétrico, topo 1/2, topo 1/3 APROVADAS pelo pixel-art-reviewer (1/2 e 1/3 na rodada 2, 4:3 na 4). Aguardando escolha.
- 2026-11-25: owner escolheu **projeção topo 1/2** e **paleta A**. Seções 0 e 1 preenchidas; `assets/palette/a-lamp.gpl` criado. Caixote e barril da prévia a refazer com as refs do owner (`design/art/refs/16x16/owner/`).
- 2026-11-25: refs de props do owner (`owner/caixas.png` com destroços, `owner/barris.png`) salvas; skill §7/§8 atualizada (sombra projetada, caixote, barril, destroços).
- 2026-11-25: barril de óleo do jogo = **tambor de aço vermelho** (owner); prévia em `design/art/bible/props-v2.aseprite`.
- 2026-11-25: owner **aprovou** caixote (moldura + painel de ripas, frente rebaixada) e tambor de óleo vermelho, com sombra projetada (`design/art/bible/props-v2.aseprite`; revisor: caixote rodada 1, tambor rodada 1 após troca). São o padrão de qualidade/estilo para props.
- 2026-11-25: item 2 (luz): 3 opções APROVADAS pelo pixel-art-reviewer (3 na rodada 3, 1 na 4, 2 na 7). Aguardando escolha.
- 2026-11-25: owner escolheu **luz opção 2 (facho como luz direcional)**, aceitando 2 direções de luz e a variante extra por sprite. Seção 2 preenchida.
- 2026-11-25: item 3 (faroleiro): opções A (chibi do template, boné), B (adulto, quepe com faixa, casaco ao joelho) e C (sueste de oleado, barra em sino) APROVADAS pelo pixel-art-reviewer (A na rodada 3, B na 6, C na 11). Prévia `design/art/bible/keeper-proportions.aseprite`. Aguardando escolha.
- 2026-11-25: owner recusou as 3 opções do item 3 e preferiu o faroleiro do painel de luz (opção 2). Redesenhado na paleta de dia em 3 direções, com cabelo curto sob o boné (aparece só no perfil e na nuca): `design/art/bible/keeper-v2.aseprite`, APROVADO pelo pixel-art-reviewer na rodada 3. Aguardando aprovação do owner e da lista de clipes.
- 2026-11-25: owner editou o sprite à mão (1 px no cabelo, barriga no perfil, queixo) e escolheu **boné marrom `#74463a`** (igual de dia e à noite) para separar do cabelo; ardósia reprovada pelo revisor (some no cabelo), creme e marrom aprovados. Tabela de fases atualizada. Lista de clipes ainda a decidir.
- 2026-11-25: owner mostrou o cabelo abaixo do boné também na frente (edição à mão). Regra do cabelo: aparece nas 3 vistas.
- 2026-11-25: owner fechou o item 3: faroleiro v2 e lista de clipes de ~47 frames, com frames extras liberados se um clipe não ficar bom. Seção 3 preenchida; brief §10 atualizado.
- 2026-12-01: item 4 (afogados): opções A "vulto de pano", B "náufrago" e C "feito de água" desenhadas por builders (Opus) e APROVADAS pelo pixel-art-reviewer (A na rodada 2, C na 3, B na 4). Fontes `design/art/bible/drowned-{a,b,c}.aseprite`, evidência `production/qa/evidence/art-bible/drowned-*`. Pendências registradas: teste nas 3 faixas do facho e em jogo só quando existirem tiles; notas baixas do revisor a aplicar na opção escolhida. Aguardando escolha do owner.
- 2026-12-01: owner recusou o 1º lote de afogados (`drowned-{a,b,c}`: "muito feio") e pediu refs. Refs de fantasmas 16x16 guardadas em `design/art/refs/16x16/drowned/` (fora do git). Lição: cabeça grande, rosto com 2 olhos, manchas grandes, mesma construção do faroleiro. 2º lote desenhado pelo lead: `design/art/bible/drowned2-{a,b,c}.aseprite`, evidência `production/qa/evidence/art-bible/drowned2-*`. A "vulto de pano" (capuz, rosto pálido, mãos juntas), B "náufraga" (cabelo molhado comprido, túnica), C "feito de água" (cabeça e ombros saindo de uma poça). pixel-art-reviewer: A APROVADA na rodada 3, B e C na rodada 4. Pendente de decisão do owner: sombra noturna `#3e4f6e` no lugar do `#2a3652` da tabela §1 (igual ao fundo, deixava o corpo oco). Notas baixas do revisor a aplicar na escolhida; teste no facho de 3 faixas e em jogo continua adiado até existirem tiles.
- 2026-12-01: owner sobre o 2º lote: só a C ("saindo da água") ficou boa; A e B "sem personalidade"; pediu algas, sangue ou algo assim. 3º lote sobre a base C (cabeça e ombros saindo de uma poça sem contorno), pensado como tipos de afogado (brief §10), não opções excludentes: `design/art/bible/drowned3-{a,b,c}.aseprite`, evidência `production/qa/evidence/art-bible/drowned3-*`. A "algas" (alga como cabelo molhado, pontas fora da silhueta, fio até a poça), B "ferido" (um corte na testa, gotas separadas; sangue rosado `#c9868a` no facho), C "enroscado" (corda torcida, boia na poça, cracas). pixel-art-reviewer: A e C APROVADAS na rodada 2, B na rodada 3. Notas: B é a mais fraca à noite em 1x; C usa ~9 cores no facho (acentos); conferir em jogo o acento quente da corda contra o casaco do faroleiro.
- 2026-12-01: owner sobre o 3º lote: gostou da figura com algas, mas quer de volta a identidade do vulto de capuz e da mulher (2º lote, A e B); a forma de água vira só o spawn ("sai com as algas e depois dá pra enxergar melhor"). 4ª folha: `design/art/bible/drowned4.aseprite`, evidência `production/qa/evidence/art-bible/drowned4-*`. Sequência de spawn: ondulação, cabeça subindo, forma de água com água pela cintura, figura revelada no lugar, figura final; quadros 1-3 compartilhados pelos tipos. A alga fica no mesmo lugar do spawn até a figura final (pontas fora da silhueta, fio no corpo) e a final pinga nos pés. pixel-art-reviewer: APROVADA na rodada 2. Notas baixas para a animação: um quadro intermediário entre a revelação e a final (sobe 4 px de uma vez); perfil da mulher no facho ainda não desenhado; ponta de alga do lado esquerdo não aparece nos perfis.
- 2026-12-01: owner aprovou a direção da 4ª folha ("ficou bom assim") e pediu pés no vulto de capuz (só a mulher tinha). Barra fechada na linha 22 + dois pés descalços na 23, iguais aos da mulher, nas 4 células do vulto. pixel-art-reviewer: APROVADA na rodada 3.
- 2026-12-01: owner pediu as mãos do vulto de capuz para os lados, como as da mulher (estavam juntas no meio). Braço de 2 px de cada lado com linha de separação e mão na ponta; no perfil, braço no meio do corpo. pixel-art-reviewer: APROVADA na rodada 5.
- 2026-12-01: owner fechou o estilo dos afogados (folha `drowned4`); seção 4 preenchida. Próximo: farol.
- 2026-12-01: item 4 (farol): refs em `design/art/refs/16x16/lighthouse/` (fora do git). Opções em 32x64, dia e noite: `design/art/bible/lighthouse-{a,b,c}.aseprite`, evidência `production/qa/evidence/art-bible/lighthouse-*`. A "listrado" (torre creme que alarga, 2 faixas ferrugem, galeria e base de pedra) e B "de pedra" (torre reta de pedra, 1 faixa creme, galeria de madeira) APROVADAS pelo pixel-art-reviewer na rodada 3; escala conferida com o faroleiro ao lado da porta (`lighthouse-scale-*`). C "com casa" reprovada na rodada 1 e não redesenhada: a casinha não cabe em 32x64 na escala do faroleiro (precisa de orçamento maior ou de virar prop separado: decisão do owner). Regras que saíram da revisão: porta com interior 8x14 (faroleiro tem 16 px); galeria como elipse com piso em meia-lua e grade; lâmpada apagada de dia; sombra projetada fica num sprite separado na camada do chão. Pendente de decisão do owner: porta noturna `#a06a4a`/`#74463a` (A) no lugar de `#4a2e26`/`#241a1e` da tabela §1; se B, parede de pedra no lugar do creme. Notas baixas para a arte final: postes da galeria, tom do lado direito da borda e da base, janelas da B.
- 2026-12-01: owner escolheu o **farol A (listrado)**. Notas baixas do revisor aplicadas (postes da galeria acompanhando a curva, terço direito da borda e da base um tom mais escuro); APROVADO na rodada 4. Seção 4 (farol) preenchida; tabela §1: porta noturna passa a `#a06a4a` `#74463a` (a anterior se fundia com o contorno e com a faixa). Casinha do faroleiro (opção C) sem decisão do owner: fora do escopo até ele pedir. Art bible completo (itens 0-4); próximo: build order passo 2 (brief §12).
- 2026-12-01: tela da ilha (brief §12 passo 2), unidade 1: tiles base de chão (grama, areia, mar; dia e noite) em `design/art/bible/ground-base.aseprite`, evidência `production/qa/evidence/art-bible/ground-base-*`. pixel-art-reviewer: areia APROVADA na rodada 1, grama e mar na rodada 2. Vocabulário da grama: tufos que nascem de uma raiz (V, lâmina de 2 px, "w"), ~6% do tile. Pendente de decisão do owner: grama noturna (rascunho `#3d4a3a`, mais clara que a areia noturna `#2a3652` da tabela §1). Nota baixa: faixa vazia y10-13 no mar, a cobrir na variante 2 ou nos frames da animação. Plano da tela: `design/art/island-screen-plan.md`.
- 2026-12-01: owner pediu arbustos, poucas árvores e pedras para a ilha ter mais vida e mandou 4 refs (`design/art/refs/16x16/island/`, fora do git). Primeiros elementos em `design/art/bible/island-props.aseprite` (arbusto, árvore pequena, pedra grande, pedra pequena, pedra no mar com espuma; dia e noite), evidência `production/qa/evidence/art-bible/island-props-*`. pixel-art-reviewer: APROVADOS na rodada 2. Regras que saíram: folhagem um tom mais escura que a grama do chão, sem mudar a paleta (dia `#3d4a3a` base, `#5f6e48` luz, `#2a3652` sombra; noite `#2a3652`, `#3d4a3a`, `#1b2438`), copa em gomos com contorno recortado, nada de pixels soltos; pedras angulares com plano de cima claro (exceção: a aresta topo/frente da pedra é só a troca de tom, sem linha escura) e nunca em domo, para não parecerem afogados à noite; pedra no mar alta e pontuda, mais escura que a água, com anel de espuma. Notas baixas a aplicar: silhueta da árvore diferente da do arbusto, manchas de luz encostadas numa linha de sombra, rachadura diagonal e um canto lascado na pedra grande. Falta da família: árvore grande torta pelo vento (~32x40), arbustos em 2-3 tamanhos, capim de praia, mais pedras, variantes iluminadas pelo facho (§2). Terceiro verde na paleta continua sendo decisão do owner.
- 2026-12-01: owner mandou mais refs (tufos de grama, tile de grama com franja escura na borda, tiles de chão, estudo de água; `design/art/refs/16x16/island/`). Chão refeito em `design/art/bible/ground-v2.aseprite` (evidência `ground-v2-*`): grama A (tufos maiores, só paleta), grama B (os mesmos tufos com lâminas em `#8a9a5a`, cor FORA da paleta, proposta de terceiro verde) e mar v2 (arcos claros quebrados no lugar dos tracinhos; ~13% do tile). Árvore grande torta pelo vento em `design/art/bible/island-tree.aseprite` (evidência `island-tree-*`). pixel-art-reviewer: retoques dos elementos APROVADOS (rodada 3), árvore grande APROVADA (rodada 3), grama A/B e mar v2 APROVADOS (rodada 2). Revisor recomenda a grama B e adotar `#8a9a5a` no chão e na luz das copas: decisão do owner (muda a paleta de 32 cores). Regras novas: marcas do tile de centro cruzam as emendas para a grade não aparecer; mar animado por morph dos arcos (1-2-3-2, ~3-4 fps), nunca deslocando a rede, com os pixels de emenda iguais em todas as variantes e frames. A areia aprovada continua em `ground-base`; os tracinhos de mar do `ground-base` ficam substituídos pelo mar v2.
- 2026-12-01: owner escolheu o chão: **grama B + mar v2**, de dia e de noite como na folha `ground-v2` (lâminas claras `#8a9a5a` de dia e `#5f6e48` à noite; mar em arcos). Com isso o **terceiro verde `#8a9a5a` entra na paleta** (33 cores; `assets/palette/a-lamp.gpl` e tabela §1 atualizados). Grama noturna fica `#3d4a3a` com bases `#1b2438` (fecha a pendência da grama à noite). Árvore grande aprovada pelo owner. Owner pediu melhorar a árvore menor e a pedra pequena sem parecer de outro jogo: redesenhadas em `design/art/bible/island-props-b.aseprite` (muda no mesmo desenho da árvore grande: copa empurrada pelo vento, tronco escuro com 1 px de luz; pedra pequena angular com plano de cima claro, rachadura e um seixo ao lado), em revisão.
- 2026-12-01: owner sobre o chão v2: não precisa de MUITOS detalhes na grama nem na água, só alguns como nas refs, sem repetir tanto. Nova regra do chão (folha `design/art/bible/ground-v3.aseprite`, evidência `ground-v3-*`): **tile de centro liso** (grama `#5f6e48`, mar `#3e4f6e`; noite `#3d4a3a`, `#0e1424`) + poucos **tiles de detalhe colocados à mão**, cerca de 1 a cada 2-3 tiles, com o vocabulário já aprovado (tufo em V com base escura, tufo pequeno, par de lâminas; arco 6x2, arco 5x2, traço de 3 px). Arcos do mar à noite em `#2a3652` (com `#1b2438` o mar virava preenchimento liso). pixel-art-reviewer: grama e mar v3 APROVADOS na rodada 2; árvore menor e pedra pequena (`island-props-b`) APROVADAS na rodada 2. Regras de colocação: mesma variante nunca a menos de 3 tiles, nunca alinhar em linha/coluna/diagonal, deixar lisos o caminho até a porta e a boca do píer, arcos noturnos a 1 tile ou mais da praia. Precisa de 5-6 tiles de detalhe de grama e 6 de mar; só os tiles de detalhe do mar animam (arco → arco curto → traço, 1-2-3-2). Com o centro liso, as bordas carregam a leitura: franja densa de tufos com lábio escuro contínuo na grama; espuma `#e9dfc6` de dia e borda clara contínua `#5a6f8c` à noite na beira do mar. A folha `ground-v2` (detalhe em todo tile) fica só como histórico.
- 2026-12-01: tiles de borda da grama sobre a areia: bloco 3x3 (4 cantos, 4 lados, centro liso) em `design/art/bible/edge-grass.aseprite`, evidência `production/qa/evidence/art-bible/edge-grass-*`. pixel-art-reviewer: reprovado na rodada 1 (1 px de tratamento por lado lia como tapete liso), APROVADO na rodada 2. Regras: lado da luz (cima e esquerda) com beirada clara contínua (`#8a9a5a`, noite `#5f6e48`) e tufos de 3 formatos com raiz escura avançando 1-2 px sobre a areia; lado da sombra (direita e embaixo) com lábio `#3d4a3a` em gomos arredondados e linha de sombra contínua na areia `#6a5040` (noite: lábio `#1b2438`, sombra `#0e1424`); faixa interna de tufinhos junto de cada beira; todo perfil com período de 16 px e cortes de canto idênticos aos dos lados. Faltam os 4 cantos internos (para o contorno em degraus da ilha), com os mesmos recuos e fase. Notas baixas: anel "costurado" da faixa interna (quebrar com tiles de detalhe perto da beira), sombra noturna `#0e1424` igual ao mar (conferir em jogo onde o anel de areia tem 1 tile).
- 2026-12-01: owner achou que a borda da grama aprovada "dá pra melhorar" e deixou a escolha com o lead ("da forma que mais combina com um jogo de ilha"). Borda refeita em `edge-grass` (mesma folha): contorno orgânico em lóbulos com a beirada clara acompanhando; franja de folhas que segue a luz (rala no lado iluminado, densa e colada ao lábio no lado da sombra); e **altura**: na beira sul aparece um **barranco de pedra de 5 px** sob os gomos de grama (`#555a70` com `#3e4f6e` sob o lábio e nas juntas, luzes `#7d8296` no topo dos blocos; noite `#3e4f6e` / `#1b2438` / `#555a70`, igual às pedras noturnas), base em degraus de 1 px e sombra `#6a5040` (noite `#0e1424`); sombra do lado leste com 2 px na altura do barranco. Terra em tons de madeira foi descartada (era a rampa do píer, da porta e dos caixotes; o brief diz ilhota rochosa). pixel-art-reviewer: APROVADO na rodada 5; 0 divergências nos cortes de 16 px, dia e noite. Regras novas a confirmar com o owner: meio-degrau de 5 px (o §0 só define 16 px por unidade de altura) e uma peça de degraus ou abertura no barranco no caminho da porta ao píer. Notas baixas: ritmo das juntas do barranco, lóbulos de cima todos com 5 px.
- 2026-12-01: owner perguntou por que a terra estava cinza e **liberou acrescentar à paleta cores que façam sentido**, pegando terra e pedra das refs; mandou mais uma ref (praia com farol, barrancos de terra altos, palmeiras; `refs/16x16/island/owner_beach_lighthouse_cliffs.png`). Barranco do `edge-grass` refeito em **terra quente**: `#84512e` (novo) com torrões `#b0723a` (novo), rachaduras e base `#4a2e26`, pedras cinza embutidas (`#7d8296` `#555a70` `#3e4f6e`); altura passou de 5 para **8 px**; noite `#242b40` (novo) com `#2a3652` e `#0e1424`. Paleta com 36 cores. As cores de terra amostradas das refs (`#724c3f`, `#884b2c`) eram quase a rampa de madeira; as novas são mais alaranjadas para separar terra de madeira. Em revisão.
- 2026-12-01: barranco de terra do `edge-grass` APROVADO pelo pixel-art-reviewer na rodada 7 (0 divergências nos cortes, dia e noite). Regras: face sul da ilha = **8 px, meia unidade de altura** (a registrar no §0 quando o owner confirmar); torrões sempre com 2 px ou mais; pedra embutida em duas variantes do tile de baixo (A com pedra 3x2, B com torrão + pedra 2x1), colocadas à mão, nunca dois A lado a lado; só as linhas locais 0-6 do tile de baixo são grama pisável. A variante A reta ainda não foi exportada nem revista. Para o caminho porta → píer: peça de escada de pedra de 2 degraus cortada no barranco, com bochechas de terra (a desenhar com o píer). Notas baixas: torrão de 1 px em (36,45), linha de base reta entre os degraus, lóbulos de cima com 5 px.
- 2026-12-01: cantos internos da grama em `design/art/bible/edge-grass-inner.aseprite` (teste em cruz de 4x4 tiles; evidência `edge-grass-inner-*`): APROVADOS na rodada 2 (emendas com os vizinhos sem divergência, dia e noite). Píer e escada em `design/art/bible/pier.aseprite` (evidência `pier-*`): escada APROVADA na rodada 2, píer na rodada 3. Píer: deque de 24 px entre contornos, tábuas de 3 px com frestas `#4a2e26` quebradas, par de pregos por tábua, uma tábua quebrada lascada mostrando água sombreada, estacas redondas fora do deque a cada 16 px (com onda `#5a6f8c` na água e sombra `#6a5040` na areia), areia invadindo a primeira tábua, face de frente e sombra deslocada na ponta sul; noite com deque `#4a2e26`, frestas `#241a1e` e só os topos das estacas e veios em `#74463a`. O píer é uma **camada por cima do chão** (não leva mar nem areia embutidos), cortado em 3 linhas de 2 tiles: cabeceira norte (sobre areia), meio repetível, ponta sul. Escada: tile que substitui um trecho da beira sul no caminho porta → píer; 2 degraus de laje de pedra de 12 px de largura (largura do faroleiro), lábio de grama por cima, extremo oeste de cada degrau na sombra; colunas x0/x15 idênticas às do tile de baixo. Nota baixa: lasca de 1 px em (16,34) do píer.
- 2026-12-02: owner aprovou o píer e pediu melhorar a escada, com 2 refs (`refs/16x16/island/owner_stairs_stone.png`, `owner_stairs_wood.png`: longarinas laterais, degraus finos separados por linha escura forte). Escada refeita no mesmo tile de `pier.aseprite`: longarinas de pedra com contorno (oeste clara `#7d8296` com topo `#8296ad`, leste `#555a70`), **3 degraus de 3 px** (borda clara, face em tom médio, linha `#241a1e`), lábio de grama por cima. Uma primeira versão com 4 degraus de 2 px foi reprovada (lia como grade). pixel-art-reviewer: APROVADA na rodada 2; colunas x0/x15 continuam iguais às do tile de baixo. Exceção registrada à regra do torrão de 2 px: em (34,12) o torrão fica com 1 px porque o contorno da escada vale mais.
- 2026-12-02: beira da areia com o mar: bloco 3x3 em `design/art/bible/edge-shore.aseprite` (evidência `edge-shore-*`). Rodada 1 reprovada (areia molhada, espuma e raso eram 3 cópias de 1 px da mesma linha: lia como biscoito com contorno). Redesenhada: espuma `#e9dfc6` seguindo a costa; água rasa `#5a6f8c` de 2-4 px com contorno próprio; segunda crista quebrada em traços `#8296ad`; areia molhada `#a0805a` de 1-2 px com mordidas; 4 lados diferentes e cantos curvos. Noite: espuma `#5a6f8c` como **borda clara contínua da ilha**, raso e molhado `#1b2438`, cristas `#2a3652`. pixel-art-reviewer: APROVADA na rodada 2, com 5 pixels de limpeza aplicados depois. Isso substitui a linha do §1 "lado sombra da ilhota (borda tom-de-mar)": a borda noturna é contínua nos 4 lados. Próximas peças: variantes B com alga/concha/seixo na areia, 4 cantos internos da praia, par de tiles da boca do píer (língua de areia), animação da espuma (morph 1-2-3-2, espuma sempre contínua); pedras do mar ficam a 1 tile de mar liso da praia.
- 2026-12-02: praia, duas peças desenhadas por builders (Opus) a partir do bloco `edge-shore`: (1) cantos internos em `design/art/bible/edge-shore-inner.aseprite` (cruz de areia 4x4 tiles; evidência `edge-shore-inner-*`), APROVADOS pelo pixel-art-reviewer na rodada 1 (cópias idênticas, emendas sem divergência, espuma em um laço); (2) boca do píer em `design/art/bible/edge-shore-pier.aseprite` (evidência `edge-shore-pier-*`): **4 tiles** na beira sul (rampa de entrada, 2 tiles planos sob o píer, rampa de saída) com a areia até a linha local 11, molhada na 12, espuma na 13 e raso nas 14-15, para as estacas da cabeceira ficarem em areia. APROVADA na rodada 2 (a 1ª versão levava a espuma até a última linha do tile e ela encostava no mar fundo de baixo). Regras: os tiles de mar logo abaixo da boca do píer ficam lisos (sem arco); cristas na última linha do tile mudam de forma só dentro dela na animação. No `pier.aseprite`, 3 pixels da sombra da estaca leste da cabeceira ((29,13-15), dia) passaram de sombra de areia para sombra de água `#2a3652`. Notas baixas: vãos de mar de 4 px na última linha da boca do píer, duas curvas internas mais fechadas.
- 2026-12-03: **primeira montagem da ilha em jogo** (cena `src/island/island.tscn`, layout em `data/island.tres`, texturas em `assets/island/` recortadas por `tools/pack_island.py`; evidência `production/qa/evidence/island/`). Revisor reprovou a rodada 1 com 3 problemas e o owner delegou a escolha das soluções: (1) **eixo**: tudo centrado em x=160 (ilha com 14 tiles de largura, farol em x146, píer nas colunas 9-10) e escada virou peça de 2 tiles com o degrau de 14 px centrado na emenda; (2) **barranco repetido**: variantes A e C do tile de borda sul, alternadas à mão com a B (folha `design/art/bible/edge-grass-bank.aseprite`, evidência `edge-grass-bank-*`); (3) **noite**: a areia noturna passa de `#2a3652` para `#555a70` (mais clara que a grama, deixa de ler como lagoa), areia molhada `#3e4f6e`, sombra na areia `#2a3652`, e a base da folhagem à noite passa a ser o verde escuro novo `#2b3a2f` (37 cores; antes era `#2a3652` e o arbusto lia como pedra). Recolorização 1:1 guiada pelo dia em todas as folhas (`tools/night_remap.lua`). Tabela §1 atualizada. Tela APROVADA pelo pixel-art-reviewer na rodada 3 (dia e noite). Notas baixas em aberto: recorte da sombra do barranco repete a cada 16 px, degrau de baixo da escada à noite tem a cor da areia, lanterna do farol sobre a espuma de trás, porta com cores de dia à noite, escada sem patamar.
- 2026-12-03: **faroleiro andando** (brief §12 passo 2). Folha `design/art/bible/keeper-walk.aseprite` (96x72, células 24x24; linhas baixo / direita / cima; 4 frames: contato, passagem, contato da outra perna, passagem), textura `assets/keeper/keeper-walk.png`, evidência `production/qa/evidence/keeper/` (folha, GIF por direção, GIF em jogo). Desenhada por builder (Opus) a partir do `keeper-v2` (cabeça, boné e tronco idênticos ao modelo; só pernas, braços e 1 px de balanço nos frames de passagem). Revisor: rodada 1 reprovada (pés patinando no perfil e os dois frames de passagem do perfil diferentes, o ciclo mancava); APROVADA na rodada 2. Para a passada desenhada (~3,5 px por frame) casar com o deslocamento, `data/keeper.tres` usa 36 px/s com a animação a 10 fps (valor de ajuste, o brief não define velocidade). Parado usa a pose do modelo (`assets/keeper/keeper-idle.png`). Notas baixas em aberto: 100 ms por frame é um pouco mais rápido que a faixa da skill (120-150 ms); no perfil só o braço distingue as duas metades do ciclo (pernas da mesma cor); sem deslocamento lateral de 1 px nos frames de passagem de frente/costas. Pendente: variantes de noite e de facho do andar.
- 2026-12-03: **faroleiro de noite** (fora do facho; §1, §2 item 2). Folha `design/art/bible/keeper-night.aseprite` (96x120, células 24x24; linha 0 parado frente / direita / costas / esquerda; linhas 1-4 andar baixo / direita / cima / esquerda), texturas `assets/keeper/keeper-{idle,walk}-night.png`, evidência `production/qa/evidence/keeper/keeper-night-*`. Mesmos pixels do modelo de dia com a troca de cores da §1 e o contorno de luar `#8296ad` posto à mão: topo do boné (menos os 2 px da direita) e o pixel de contorno mais à esquerda de cada linha; lados de baixo (sob a aba, queixo, sob o pé levantado) ficam escuros. **À noite o perfil esquerdo tem células próprias, não é espelhado pelo motor** (a lua é fixa em cima-esquerda): contorno de luar no lado do rosto, casaco com o tom claro no peito e o escuro nas costas. Não "consertar" de volta para espelho. De dia a esquerda continua espelhada. Revisor: rodada 1 reprovou o perfil esquerdo (casaco sombreado pelo lado errado, pixel de luar solto na aba); APROVADO na rodada 2. Notas baixas em aberto: os contrastes da §1 (casaco 3.1, luar 4.0) só valem sobre grama/sombra; sobre a areia noturna `#555a70` medem 1.76 e 2.24 (lê pelo matiz); cabelo/calça `#3e4f6e` = areia molhada noturna e boné = tábuas do píer. Conferido em jogo: ordem de desenho atrás do farol e da árvore e andar na diagonal (`keeper-behind-lighthouse.png`, rota `--demo-behind`); atrás da torre o faroleiro fica totalmente coberto por ~1 s. Pendente: variante de facho.
