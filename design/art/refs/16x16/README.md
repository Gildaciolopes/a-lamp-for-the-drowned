# Refs 16x16: escolhidas pelo owner (2026-11-24)

Imagens de terceiros: só estudo, nunca copiar nem colocar no jogo (PNG/GIF/JPG/aseprite fora do
git, ver `.gitignore`). Ler com a ferramenta de imagem antes de desenhar. O guia que junta tudo
isso é a skill `pixel-art-16x16` (`.claude/skills/pixel-art-16x16/SKILL.md`).

| Arquivo | Lição |
|---|---|
| 01_tiles_tijolo_masmorra | Kit de tiles de parede: peças de borda (cantos, T, cruz, ponta), buraco escuro, porta/arco, espinhos. Contorno escuro só no lado de fora do bloco; tijolo com 1 px de luz no topo e 1 px de sombra embaixo; parte de baixo do bloco mais escura (gradiente de 3 faixas). Água = 2 tons + linha clara na borda |
| 02_nuvens_slynyrd | Construção em 4 passos com 4 cores: silhueta plana -> sombra grande embaixo -> 3o tom no vão das bolhas -> luz no topo. Bolhas de tamanhos diferentes, base reta e comprida. Paleta é rampa com mudança de matiz (bege -> lilás -> azul acinzentado) |
| 03_esfera_rappenem | 9 passos de sombreamento: contorno+base, sombra primária, 2a sombra+luz, terminador (linha mais escura entre luz e sombra) + brilho especular, luz rebatida + contorno colorido, AA, variação de cor, sombra projetada, limpeza |
| 04_madeira_arvore_emil | Blob (1 cor, silhueta) -> Shape (2 cores, desenha as formas: tufos de folha, raízes, anéis) -> Shade (3 cores). Luz vinda de um lado fixo (seta). Copa = tufos agrupados, não ruído. 3 cores por material bastam |
| 05_machado_steinb | Shape -> Line (contorno escuro, não preto puro) -> Volume (planos: lâmina com face clara, chanfro, borda brilhante) -> Final (textura sutil de veio no cabo, brilho no fio). Cabo em diagonal limpa (degraus iguais) |
| 06_pocao | 9 passos: contorno+base, sombra simples, trocar cor da borda (contorno do líquido vira tom escuro do líquido), AA se precisar, luz, 2a sombra, especular, bolhas + luz de fundo (backlight), brilho/aura final |
| 07_melancia | Rough shape -> Outline -> Shading -> Polish: polish = contorno colorido (selout) no lado da luz, textura pontual, sementes em grupos |
| 08_aco_viga | Mesmo processo em metal: planos claros e escuros fortes, brilho fino nas arestas, contorno escuro quente |
| 09_tilesheet_bordas_topo | Tile de chão/parede: foco nas bordas e no topo; centro escuro e liso (não distrai); topo é a faixa mais clara (~1/4 do tile, onde o jogador pisa); comece com a cor mais escura de fundo, depois desenhe os lados, depois espelhe; cantos de baixo estilizados; detalhes pequenos, centro sólido |
| 10_tileset_pedra_voidxel | Pedra: faixas de camadas -> curvar camadas e agrupar pedras em baixo -> contornar pedras do topo com sombra/rachadura -> luz nas pedras do topo; bordas casam para repetir (tileável). 5 tons |
| erisesra/template/ | **Character Template Pack** (Eris Esra, itch.io, grátis). Base 16x16 (canvas 24x24) e 16x32 (canvas 32x32), 8 direções (5 desenhadas + espelho), idle 4f, walk 4f, run 6f, attack 6f, jump 5f, interact 4f, rotate 8f. `.png` e `.aseprite`. Licença no `Read Me.txt`: pode usar em jogos (crédito apreciado); proibido revender/reempacotar |
| erisesra/expressions/ | Folhas de estudo de expressão (exercício vazio: 18 emoções para desenhar em 16x16, 16x32, 32x32) |
| erisesra/page_gifs/ | GIFs/prints da página: rotação 8 direções (03-06), sheet completa (02), exemplo do personagem dentro de um jogo (26), dica de escala nearest-neighbor no Aseprite (23-24) |

Medidas tiradas do template 16x16 (pixel a pixel, ver skill): ver seção "Anatomia de referência".

## Lote 2 (2026-11-25): revisado pelo lead + 3 agentes

Tudo grátis no itch.io; guardado só para estudo local (fora do git). Licenças: Cyangmou permite
postar 1 prancha por vez em discussão com link, proíbe repostar a coleção; DeepDive permite usar
em jogo, proíbe redistribuir; gamepad-ui é CC0; Zamana: tutorial grátis (só estudo).

| Pasta / arquivo | Lição | Vale? |
|---|---|---|
| cyangmou/projection/PAK_isoguide_30_34AxonometricVS34Oblique_remaster | **A mais importante**: top-down 3/4 = tiles em rpg oblique (1:1) + objetos em dimétrico 4:3 | sim |
| cyangmou/projection/…_29_rpgView, …_32_RPGViewExample | razão 4:3 (topo = 3/4), jogo real medido (Tower 57) | sim |
| cyangmou/projection/…_15_ObliquePixelProjections, …_18_cabinetVSpixelCabinet, …_35_IsometricVsPixelIso | ângulos de linha limpos: 1:1 e 2:1 | sim |
| cyangmou/projection/…_04_taxonomy | mapa dos termos | sim |
| cyangmou/projection (resto: militar, trimétrico, isométrico verdadeiro, Diablo, história) | não serve para jogo 3/4 de 1 tela | não |
| cyangmou/pixel-perfect/…pdf | p.8-9 escala inteira e proporção de tela; p.14-15 setup low-res, "pixel-consistente", mixels. O título ("não tem significado") é opinião; os fatos são escala inteira e mixels | sim |
| deepdive/*/Basic 4x.png | silhueta forte em 10-14 px, objeto na mão quebrando o contorno, capuz com fenda do rosto, corpo escuro + acento | sim (forma) |
| deepdive/magical GlowingWisp, WaterElemental; monster Bloodshot Eye, Death Slime; demon (linha de morcegos) | corpos sem membros com brilho; squash de blob pela largura; silhueta pura | sim |
| deepdive (paleta) | **medido**: 15-36 cores por sprite, paleta por criatura, contorno quase preto `#1d1d1c`, luz inconsistente, variantes quase duplicadas, tom de fantasia saturado. Não copiar paleta nem tom | não |
| zamana/001_impact PNG 02-06, 12 | antecipação de 3 frames, pose de contato, smear sólido, poeira em espiral, rastros de vento contra a ação | sim |
| zamana/002_explosion PNG 02-12 | curva rápido→lento, direção física (sobe no fim), blob redondo → fragmentado, cor por temperatura, marca que fica | sim (princípios) |
| zamana 001 PNG 07-11 | inversão de cor, RGB split, tremor pesado: não combina com tom melancólico nem com 16 px | não |
| greatdocbrown/gamepad-ui | prompts de controle: grade 12-16 px, glifo 3x5, estados (normal/pressionado), bisel. Só referência de layout; não entra no jogo | sim (layout) |

Conclusões aplicadas na skill `pixel-art-16x16`: §1 (pixel-consistente), §1.1 (projeção), §2
(acento de brilho, packs só para forma), §4 (exceção do brilho, contorno neutro), §5 (leitura
em 10-14 px, figura sem rosto), §6 (squash de blob), §7 (parede topo/frente), §10 (checklist),
§13 VFX, §14 UI.

## Refs do owner para props (2026-11-25)

| Arquivo | Lição |
|---|---|
| owner/caixas.png | Caixote no topo ~1/2: tampa clara com painel de ripas verticais e moldura, lábio de luz entre tampa e frente, frente mais escura com moldura e painel rebaixado; empilha em módulos iguais (pilhas de 1-5); sombra de chão escura deslocada; selecionado = contorno claro de 1 px por fora. **Já traz os destroços**: caixote quebrado = 3-4 tábuas soltas em diagonal + lasca de 1-2 px, mesma paleta e mesma luz (serve de modelo para todo prop destrutível) |
| owner/barris.png | Barril com barriga (mais largo no meio), aros de metal curvos acompanhando a elipse, aduelas com veio e luz na esquerda, tampa de tábuas com aro escuro; também tambor de aço e bombona; versões 1x pequenas leem pela silhueta + cor do aro |

## Refs de afogados / fantasmas (2026-12-01, buscadas pelo lead a pedido do owner)

Pasta `drowned/` (prévias públicas de packs do itch.io; só estudo, fora do git): snoblin (ghost-pixel-rpg),
krinjl (ghost), rogarca (room-g16-ghost), quillgrafit, deepdive (undead-asset-pack), creasta, avosgrosimbourg.
Lição: fantasma 16x16 que lê bem tem cabeça grande, rosto de 2 olhos, 3 tons em manchas grandes, silhueta
limpa e contorno escuro; sem rosto vira borrão. Não copiar forma nem paleta.

## Refs do owner para a ilha (2026-12-01)

Pasta `island/` (imagens de terceiros, só estudo, fora do git): `owner_topdown_forest.png`,
`owner_lowpoly_lighthouse_island.png`, `owner_gif_1.gif` (vila costeira top-down), `owner_gif_2.gif`
(bosque de outono). Pedido do owner: arbustos, poucas árvores e pedras, para a ilha ter mais vida.
Lições: copa redonda em gomos com sombra escura no chão e tronco curto visível; pedra com plano de cima
claro e base escura, e pedra no mar com espuma na linha d'água; borda da grama com lábio escuro; beira do
mar com linha de espuma clara; ilha = platô de grama sobre anel de areia, pedras espalhadas na areia e
dentro do mar, píer de madeira sobre estacas. Não copiar forma nem paleta.
