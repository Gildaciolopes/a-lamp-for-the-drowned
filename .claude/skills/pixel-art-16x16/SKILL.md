---
name: pixel-art-16x16
description: The owner's rules for drawing and animating 16x16 pixel art by hand (characters, tiles, props, items, VFX) for small games. Use whenever drawing, redrawing, animating or reviewing any 16x16 / 16x32 sprite, tile or item, starting a new 16x16 game's art, or picking a palette. Covers the fixed rules (hand-drawn only, no generation), the refs, the anatomy measured from the Eris Esra template, palette, shading passes, animation frame counts and offsets, tiles, and the mandatory review loop with a second agent.
---

# Pixel art 16x16: guia do owner

Vale para Claude e **todos** os agentes que desenham ou revisam arte. Fonte: refs escolhidas
pelo owner em `design/art/refs/16x16/` (ler o `README.md` dela e abrir as imagens antes de
desenhar) e o Character Template Pack da Eris Esra (`design/art/refs/16x16/erisesra/`).

## 0. Regras fixas (owner, 2026-11-24)

1. **Tudo à mão.** Cada pixel é colocado de propósito: ASCII rows + legenda (`draw_rows` do MCP
   aseprite), `draw_pixels`, ou o próprio Aseprite. Nunca gerar arte por código: sem
   ruído/aleatório, sem polígono/elipse como arte final, sem auto-shade por mapa de região,
   sem rotsprite/rotação de membros, sem tween de posição como movimento principal, sem
   "stamp" de detalhe repetido.
2. **Script só para olhar e empacotar**: ampliar (nearest), contar cores, despejar ASCII para
   conferir, montar sheet/GIF, exportar. Script nunca cria nem altera pixel.
   Copiar um frame inteiro e redesenhar a parte que muda é permitido (é como o Aseprite faz).
3. **Nunca protótipo, nunca arte rápida.** Pode demorar o quanto for. Nada é mostrado ao owner
   sem passar no checklist (§10) e na revisão de outro agente (§9).
4. **Toda arte tem meta antes de começar**: o que é, tamanho, paleta, direção de luz, ref que
   guia, e (animação) lista de poses-chave. Escreva isso em 3-6 linhas antes do primeiro pixel.
5. **Legível primeiro.** Se a silhueta em 1 cor não diz o que é, mudar a forma; detalhe não
   salva forma ruim.

## 1. Grade, canvas e escala

| Coisa | Tamanho |
|---|---|
| Tile de mundo | 16x16 |
| Personagem pequeno (chibi) | figura 16 de altura x ~12 de largura, **canvas 24x24** (folga para ataque/pulo) |
| Personagem alto | figura 16x32, **canvas 32x32** |
| Item/ícone | 16x16 (desenho em ~12x12, 2 px de margem) |
| Inimigo pequeno | 16x16; grande 32x32 (2x2 tiles) |
| Resolução do jogo | 320x180 (20x11 tiles) ou 256x144; escala inteira, filtro nearest, sem subpixel |

- Pés tocam a **última linha da figura** em todos os frames no chão (linha de chão fixa).
  Pivô = centro dos pés. No template 24x24 a figura ocupa as linhas 8-23 e as colunas 6-17.
- Nada de pixel meio-transparente em sprite (alpha só 0 ou 255).
- **Pixel-consistente** (Cyangmou, "Pixel-perfect has no meaning" p.14-15): todo texel na tela
  tem o mesmo tamanho. Proibido escalar, rotacionar por ângulo livre ou posicionar em fração de
  pixel qualquer sprite (vira "mixel"). Posição final de sprite e câmera sempre inteira. Rotação
  só desenhada (ex.: facho em 8 ângulos, cada um desenhado). Janela de outra proporção → escala
  inteira com barras (letterbox), nunca esticar.

### 1.1 Projeção (decidir 1 vez por jogo, no art bible)

Refs: `cyangmou/projection/` charts 29, 30, 32, 15, 04. "Top-down 3/4" **não é isométrico**; é
uma projeção paralela, e os jogos misturam duas:
- **Tiles e chão: rpg oblique**: topo e frente empilhados, ambos 1:1, grade 16x16 quadrada.
- **Objetos e personagens: "rpg-view" (dimétrico 4:3)**: o topo encolhe para 3/4 da largura (um
  cubo de 16 de largura tem topo de 12). Em 16x16 isso ocupa muito; muitos jogos achatam o topo
  para ~1/3-1/2 (decisão do art bible, não regra da ref).
- Face frontal = vertical e mais escura; topo = faixa mais clara. Todos os props do jogo usam a
  **mesma razão topo/frente**; uma direção de luz.
- Linhas inclinadas só **1:1 (45°)** ou **2:1 (26,57°)**, que dão degraus limpos; outros ângulos
  (30° isométrico verdadeiro, cubo 4:3 girado 45°) dão degraus sujos.

## 2. Paleta

- Jogo inteiro: **16-32 cores**, fixas num arquivo de paleta (`.gpl`/`.aseprite`) antes de
  desenhar. Nenhuma cor fora dela (conferir com `get_color_stats`).
- Por material: **rampa de 3 tons** (sombra, base, luz); 4-5 só em material importante.
  Árvore/madeira da ref 04 = 3 cores; nuvem 02 = 4; pedra 10 = 5.
- **Hue shift**: sombra vai para o frio/saturado (roxo, azul), luz vai para o quente/claro
  (amarelo, creme). Nunca escurecer só tirando brilho (vira cinza morto).
- **Contorno escuro quente, nunca preto puro** (template: `#2f2522`). Personagem inteiro com
  um contorno; tiles de fundo podem ter contorno só no lado de fora do bloco (ref 01).
- Materiais vizinhos diferem em **valor** (claro/escuro), não só em matiz.
- Personagem 16x16: **4-6 cores** (template: contorno, sombra, base, meio-tom, blush = 5).
- Fundo: menos contraste e menos saturação que o personagem; personagem é o ponto mais
  contrastado da tela.

- Criatura com brilho próprio (olho, lanterna, chama): +1 cor de acento, total ≤ 7. O acento
  é o ponto que o olho lê primeiro (corpo escuro + acento claro, refs `deepdive/demon`,
  `deepdive/monster` Bloodshot Eye).
- Packs comerciais (DeepDive etc.) servem para **forma, silhueta e ritmo**, nunca para paleta:
  medido, eles usam 15-36 cores por sprite e uma paleta por criatura. Isso não é o nosso padrão.

Paleta do template (estudo, não usar como está): `#2f2522` contorno, `#b9b3a1` sombra,
`#e7d5c6` meio-tom, `#faf3e8` base, `#d19da7` blush.

## 3. Processo de desenho (todas as refs seguem isto)

Cada passo é uma passagem separada, conferida antes da próxima (ampliar 8x e olhar):

1. **Blob / silhueta**: 1 cor, só a forma. Lê como o objeto? (ref 04 "Blob", 05 "Shape").
2. **Shape / linha**: contorno + 2 cores; desenhar as formas internas (tufos de folha, anéis,
   planos da lâmina, divisão cabeça/corpo). Linhas limpas (§4).
3. **Volume / shade**: 3a cor; sombra do lado oposto à luz e embaixo de saliências (queixo,
   copa, aba). Planos, não gradiente.
4. **Polish**: luz pontual/especular, luz rebatida embaixo, contorno colorido (selout) no lado
   da luz onde ajuda, textura **pontual e agrupada** (sementes, veio, rachadura), limpar
   pixels soltos.

Esfera da ref 03 = passos de sombreamento em ordem: base → sombra primária → 2a sombra + luz →
terminador (faixa mais escura entre luz e sombra) + especular → luz rebatida + contorno
colorido → AA → variação de cor → sombra projetada → limpeza.
Poção ref 06: o contorno da parte interna troca para o tom escuro do próprio material
("swap edge color"); bolhas e backlight só no fim.

## 4. Linha e pixel limpos

- Diagonais com degraus iguais (1-1-1, 2-2-2); curvas com degraus que crescem/diminuem
  gradualmente (1,1,2,3 e não 1,3,1).
- Sem "doubles" em L em linha de 1 px; sem pixel órfão; sem "jaggies" (degrau fora do padrão).
- Linha de contorno sempre 1 px; nunca 2 px de contorno grudado.
- **Sem dithering e sem AA em personagem 16x16.** AA só em objetos ≥ 24 px ou curvas grandes de
  cenário, e só com tom intermediário que já existe na paleta.
- Luz: **uma direção fixa por jogo** (padrão: topo-esquerda). Nada de pillow shading (centro
  claro com anel escuro na borda toda).
- Exceção única: brilho próprio de uma criatura/objeto (olho, lâmpada) é cor de acento, não
  segunda fonte de luz; ele não ilumina o resto do sprite.
- Contorno quase preto neutro (estilo DeepDive) é uma escolha de estilo válida, mas o nosso
  padrão é escuro **quente**; trocar só por decisão no art bible.

## 5. Anatomia de referência 16x16 (medido do template Eris Esra)

Frente, idle (`K` contorno, `D` sombra, `L` meio-tom, `M` blush, `H` base). Estudo, não copiar:

```
.........KKKKKK.........  y8   topo da cabeça (6 px de contorno reto em cima)
........KDHHHHDK........
.......KDHHHHHHDK.......
.......KHHHHHHHHK.......       cabeça 10 de largura x 9 de altura (linhas 8-16)
.......KHHHHHHHHK.......
......KDHHKHHKHHDK......  y13  orelhas: 1 px pra fora nas laterais
......KDHHKLLKHHDK......       olhos: 1x2 cada, 2 px de vão entre eles, na metade de baixo da cabeça
.......KHMMHHMMHK.......       blush 2x1 logo abaixo e por fora dos olhos
........KHHHHHHK........
.........KDDDDK.........  y17  pescoço/queixo = faixa de sombra de 4 px (separa cabeça do corpo)
........KHHHHHHK........
.......KHDHHHHDHK.......       tronco 6-10 px; braços = colunas de 1-2 px coladas, separadas
......KHHDHHHHDHHK......       do tronco por 1 linha de sombra
......KHHDHHHHDHHK......
.......KKDDKKDDKK.......  y22  pernas 2 px cada, vão de contorno entre elas
........KHHKKHHK........  y23  pés = linha de chão
```

Proporções: cabeça ≈ 9/16 da altura (chibi, rosto legível); corpo+pernas 7 px. Cabeça
nunca flutua: queixo toca o tronco pela faixa de sombra.
16x32: mesma cabeça (~10x10), corpo longo; pernas ~8 px; braços pendem até o meio da coxa.

Direções: desenhar **5** (baixo, baixo-direita, direita, cima-direita, cima); as 3 da esquerda
são espelho. 4 direções = baixo, direita, cima (+espelho). Plataforma lateral = só direita.
- Lado: cabeça 9 de largura, 1 olho na frente, orelha vira sombra `D` + meio-tom na nuca;
  tronco mais estreito (6-7); braço de trás vira sombra.
- Costas: sem rosto, nuca com sombra lateral, mesma silhueta da frente.
- Diagonal: rosto deslocado 1-2 px para o lado que olha, 1 orelha visível.

Leitura em 10-14 px (refs `deepdive/*/Basic 4x.png`): cabeça e ombros grandes sobre base
pequena; **1 objeto na mão quebrando o contorno de um lado** (cajado, lanterna, vara) dá
identidade e um idle legível; capuz vira oval escura com a fenda do rosto clara (rosto barato).
Figura sem rosto (vulto, espírito, blob): a silhueta e 1 acento carregam tudo; não desenhar
olhos/boca "de enfeite".

## 6. Animação

Pose a pose: cada pose-chave é **redesenhada** (copiar frame anterior, apagar a parte que
move, redesenhar). Corpo inteiro participa. Silhueta de cada frame tem que ler sozinha.

Contagens e movimentos medidos no template (16x16, canvas 24):

| Clip | Frames | ms/frame | O que muda |
|---|---|---|---|
| idle | 4 | 180-250 | só 1 px: pés/braços/barriga; cabeça parada (ou bob de 1 px em 2 dos 4) |
| walk | 4 | 120-150 | contato → passagem (cabeça **sobe 1 px**, perna de trás dobrada) → contato oposto → passagem; braço oposto à perna |
| run | 6 | 80-100 | corpo inclinado 1 px à frente, passada maior, 2 frames de voo (sem pé no chão), braços dobrados largos |
| attack | 6 | 60-100 (segurar o golpe 2x) | pronto → antecipação (corpo recua **2 px**) → antecipação máxima (recua **3 px**, inclina) → **smear** (forma esticada sólida e contornada, até 15 px de largura, 1 frame) → follow-through (corpo **avança 4 px**) → recuperação |
| jump | 5 | 80-120 | agacha (squash: cabeça desce 2 px, corpo alarga) → impulso (estica) → subida → ápice (pernas recolhidas) → queda/aterrissa (squash de novo) |
| interact | 4 | 120 | braço estende, segura, volta |
| hurt | 2-3 | 80 | recuo 1-2 px + 1 frame de flash (troca de paleta, não desenho novo) |
| death | 5-8 | 100-150 | cai em arco, último frame segurado |

Princípios em escala pequena:
- **Squash/stretch** = 1-2 px, não mais (em 16 px isso já é 10%). Exceção: corpo mole sem
  membros (blob, água, lodo, vulto) muda de **largura** 1-2 px por frame e pode ir a 30-50% no
  pulo/impacto (ref `deepdive/monster` Death Slime).
- **Antecipação** antes de todo movimento forte; **follow-through** em cabelo/capa/rabo 1 frame
  atrasado.
- **Timing**: segurar poses-chave (frame mais longo), passar rápido pelas intermediárias.
- **Pés não deslizam**: velocidade no jogo = passada / duração do ciclo.
- **Arcos**: cabeça e mãos percorrem arcos, não linhas retas.
- Smear de ataque é desenho sólido (com contorno e sombra), nunca blur ou linhas de vento soltas.
- Clipe fecha o loop: último frame leva ao primeiro sem salto.

## 7. Tiles (refs 01, 09, 10)

- Comece pela cor **mais escura** como fundo do tile; construa as formas (tijolos, pedras) por
  cima.
- **Detalhe nas bordas e no topo; centro escuro, liso e calmo** (não distrai). Topo é a faixa
  mais clara, ~1/4 do tile (é onde o jogador pisa).
- Desenhe primeiro um lado; quando forma e luz estão certas, espelhe para o outro mantendo o
  centro escuro. Cantos de baixo podem ser estilizados.
- Pedra: faixas de camadas → curvar e agrupar pedras embaixo → contornar as de cima com
  sombra/rachadura → luz no topo de cada pedra.
- Tijolo: 1 px de luz em cima, 1 px de sombra embaixo; bloco escurece para baixo em 3 faixas.
- **Teste de repetição obrigatório**: montar 3x3 do tile (e com os vizinhos do autotile) e
  olhar ampliado; nenhuma emenda visível, nenhum padrão "xadrez" chamando atenção.
- Kit mínimo de plataforma: topo-esq, topo, topo-dir, lado-esq, centro, lado-dir, baixo
  (esq/meio/dir), pontas e cantos internos; 2-3 variações do centro e do topo.
- Props apoiados no chão (linha de base encostada), com **sombra projetada** (ref 03 passo 8): forma
  própria e escura no chão, saindo do ponto de contato para o lado oposto à luz (luz cima-esquerda
  → baixo-direita), 2-3 linhas, ponta arredondada, 1 tom da paleta mais escuro e saturado que o chão,
  mesmo valor e estilo em todos os props. Nunca uma faixa de 1 linha do tamanho da base.
- Parede/bloco em top-down 3/4: faixa de topo (luz) + face frontal (altura, mais escura); a
  altura cresce em passos de 16 px; props seguem a mesma razão topo/frente dos tiles (§1.1).

## 8. Itens e objetos (refs 04-08)

- Item 16x16 lê de longe: silhueta forte e inclinada (machado em diagonal), 1 material
  principal + 1 de apoio.
- Metal: planos duros claro/escuro, brilho fino de 1 px na aresta, especular de 1-2 px.
- Vidro/líquido: contorno interno no tom escuro do líquido, reflexo curvo, backlight do lado
  oposto à luz.
- Madeira: veio em traços curtos agrupados, nunca listras paralelas regulares.
- Folhagem: tufos (grupos de 3-6 px) de tamanhos variados, sombra entre tufos, nunca pixel
  salpicado.
- **Caixote** (ref `owner/caixas.png`): tampa clara com moldura + painel de ripas e 1-2 juntas;
  lábio de luz na aresta tampa/frente; frente mais escura com moldura e painel rebaixado (sombra
  no topo/esquerda do rebaixo). Empilha em módulos iguais. Destrutível = desenhar também os
  **destroços** (3-4 tábuas soltas em diagonal + 1 lasca), mesma paleta e luz.
- **Barril/tambor** (ref `owner/barris.png`, 3 tipos: madeira, tambor de aço, bombona). **Escolher o
  tipo pela função** (óleo = tambor de aço; vinho/água = madeira), não pela primeira imagem da ref.
  Comum a todos: tampa-elipse na razão de topo do jogo, mais clara que o lado (topo pega luz),
  luz à esquerda, sombra à direita. Tampa nunca com 2 pontos simétricos nem tom de pele (vira rosto).
  - Tambor de aço: lados retos, borda da tampa enrolada (clara) com sombra interna sob ela,
    1 bujão fora do centro, 2 frisos em arco (linha clara sobre linha escura, cedendo no meio).
  - Madeira: barriga (2 px mais larga no meio, degraus 2-5-2), tábuas correndo a tampa inteira,
    aros de metal dentro do contorno em arco (o de baixo cede mais).

## 9. Loop de revisão (obrigatório, owner)

Depois de **cada** passagem relevante e antes de mostrar ao owner:

1. Exportar: 1x (tamanho real), 8x ampliado (nearest) sobre fundo cinza neutro e sobre o fundo
   real do jogo; animação também como GIF 6x e como tira de frames lado a lado.
2. Olhar você mesmo (Read na imagem) com o checklist §10. Corrigir.
3. **Mandar para outro agente revisar** (Agent tool, `subagent_type: "pixel-art-reviewer"` (`.claude/agents/`), ou `art-director`
   com `model: "sonnet"`). O brief leva: os caminhos das imagens exportadas, a meta
   da arte (§0.4), os caminhos das refs relevantes e este arquivo. **Não** leva sua opinião
   ("acho que está bom"): o revisor tem que olhar sem âncora. Peça a resposta como lista de
   problemas com coordenada (x,y / frame) e gravidade.
4. Corrigir tudo que for real; repetir 1-3 até o revisor não achar nada sério e o checklist
   passar inteiro.
5. Só então mostrar ao owner: imagem/GIF + 1 linha do que foi feito e do que o revisor apontou.

Veredito da revisão: `APROVADO` · `PROBLEMAS` (lista) · `NÃO AVALIADO` (o revisor não rodou,
não abriu as imagens, ou a exportação falhou). `NÃO AVALIADO` nunca vale como aprovado: dizer
ao owner, com o motivo, que a revisão não aconteceu.

## 10. Checklist (tudo tem que passar)

- [ ] Silhueta em 1 cor lê como o objeto/pose.
- [ ] Só cores da paleta; ≤ 6 no personagem; contorno escuro quente, não preto.
- [ ] Luz de uma direção só, consistente com o resto do jogo; sem pillow shading.
- [ ] Linhas sem jaggies, sem doubles, sem pixel órfão; contorno 1 px.
- [ ] Partes conectadas (cabeça no corpo, cabo no machado, folhas no galho).
- [ ] Proporção da anatomia §5 (ou a definida no art bible do jogo) mantida em todos os frames.
- [ ] Animação: pés na linha de chão, sem deslizar; antecipação e follow-through; loop sem salto;
      cada frame lê sozinho; volume da figura constante (não encolhe/cresce sem querer).
- [ ] Tile: teste 3x3 sem emenda; topo claro, centro calmo.
- [ ] Projeção: linhas inclinadas só 1:1 ou 2:1; razão topo/frente igual à do resto do jogo;
      nada escalado/rotacionado pela engine (sem mixels).
- [ ] Contraste: personagem destaca do fundo do jogo em escala 1x.
- [ ] Revisor (outro agente) passou.

## 11. Anti-padrões (nunca)

Arte gerada por código ou aleatória · polígonos/elipses como arte final · gradiente
liso · dithering em sprite pequeno · preto puro de contorno · mais de 1 fonte de luz ·
textura de ruído espalhada · tile com centro cheio de detalhe · animação feita movendo o
sprite inteiro (tween) · membros rotacionados por código · frame intermediário que é só
cópia deslocada · mostrar ao owner antes do loop §9.

## 12. Estrutura sugerida num projeto novo 16x16

```
design/art/art-bible.md        paleta, luz, proporções, lista de clipes (decididos com o owner)
design/art/refs/<área>/        refs do owner + README com a lição de cada (imagens fora do git)
assets/palette/<jogo>.gpl      paleta fixa
assets/<tipo>/<nome>/          <nome>.aseprite (fonte, camadas e tags por clipe) + sheet .png exportada
production/qa/evidence/        capturas 1x/8x e GIFs revisados
```
Fonte da verdade = o `.aseprite` (tags = nomes dos clipes). PNG é exportado, nunca editado à
parte.

## 13. VFX (efeitos)

Refs: `zamana/001_impact` (PNG 02-06, 12) e `zamana/002_explosion` (PNG 02-12). Princípios
sólidos das refs; números de frames/ms abaixo são **valores iniciais nossos para ajustar no
jogo**, não vêm da ref.
- Meta antes de começar: o que é, tamanho (16x16 ou 32x32), paleta, direção, nº de frames.
- **Antecipação → contato → absorção → liberação** (impacto). Antecipação ~3 frames; ir direto
  à pose de contato; smear sólido e contornado liga os frames.
- **Ataque rápido, decaimento lento**: chega ao tamanho máximo em 1-2 frames, some em 3-5.
  O frame de contato é o mais claro e fica 1 frame a mais.
- Forma: começa simples (ponto, círculo, linha) e termina fragmentada (gotas, pixels de 1 px).
- **Cor por energia/temperatura**: centro claro/quente → borda escura/fria; esfria até virar
  fumaça. Só cores da paleta (rampa de 3-4 tons).
- Direção física: o efeito sai perpendicular à superfície, superfícies limitam a forma, ar
  quente sobe no fim; poeira se afasta do impacto e enrola em espiral nas pontas.
- Partículas secundárias de 1-2 px, 3-6 por efeito em 16 px, em arcos físicos.
- Deixa marca quando faz sentido (poça, rachadura, restos).
- Esmaecer: trocar para tons mais escuros da paleta frame a frame. Alpha do nó (modulate) só
  para fade do objeto inteiro (névoa, brilho do facho) e só se o art bible permitir.
- Screenshake/flash são código, curtos e no eixo da força; em jogo melancólico, pouco ou nada.
- Não escalam para 16 px / não usar: RGB split, inversão de cor, nuvens com muitos lobos
  (precisam de ≥ 48 px), cores fora da paleta.
- Valores iniciais: faísca/impacto 4-6 frames (40-70 ms); respingo 5-6 (60-80 ms); explosão
  pequena 6-8 (50-80 ms); névoa/fumaça em loop 6-8 (120-200 ms).

## 14. UI e prompts de controle

Ref de tamanho e layout: `greatdocbrown/gamepad-ui` (CC0, alta qualidade, paleta Rosy-42). Não
entra no jogo: a arte que entregamos é feita por nós, na paleta do jogo; uso temporário só como
placeholder de dev marcado, nunca em build de release.
- Botão 12x12 ou 16x16; tecla 12-16 de altura, larguras em múltiplos de 4; glifo 3x5 px
  centralizado com 1 px de margem, legível em 1x.
- Contorno 1 px escuro da paleta (o mesmo do jogo); bisel: 1 px claro em cima/esquerda, 1 px
  escuro embaixo/direita.
- Estados desenhados: normal, pressionado (afunda 1 px + 1 tom da rampa), desabilitado (escuro,
  sem brilho).
- Só os prompts que o jogo usa (4-6), para teclado e 1 layout de controle genérico.
- Caixa de texto: contorno 1 px, fundo escuro, texto claro; fonte pixel na grade de 8 px.
- Mesma paleta do jogo; destaque de interação = 1 cor de acento usada com parcimônia.
