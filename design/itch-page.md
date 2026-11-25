# Página no itch.io: tudo para montar e lançar

Ficha viva: atualizar conforme o jogo cresce. Textos em inglês (página principal) e
português (bloco no fim da descrição). Limites e campos do itch mudam: conferir no formulário
"Edit game" na hora de publicar.

## 1. Campos do formulário "Create new project"

| Campo | Valor |
|---|---|
| Title | A Lamp for the Drowned |
| Project URL | `https://<seu-usuario>.itch.io/a-lamp-for-the-drowned` |
| Short description / tagline | Seven nights alone in a lighthouse. Who is the light really for? |
| Classification | Games |
| Kind of project | HTML (jogável no navegador) + downloads (Windows/macOS/Linux) |
| Release status | In development (demo/devlogs) → Released na v1 |
| Pricing | Free ou "No payments"/"Donate" (portfólio: grátis com doação opcional recomendado) |
| Genre | Survival (alternativa: Adventure) |
| Tags (até 10) | pixel-art, lighthouse, atmospheric, mystery, folklore, short, story-rich, top-down, singleplayer, godot |
| AI generation disclosure | **Responder com honestidade** (regra do itch; omitir pode levar à remoção da página). Marcar graphics, code e text (sound só se houver). A estratégia para não ser julgado é contar o processo: ver §1.1 |
| App store links | — |
| Languages | English, Portuguese (Brazil) |
| Inputs | Keyboard, Gamepad |
| Accessibility | Subtitles (rádio legendado), Configurable controls (se feito), Color-blind friendly (se testado) |
| Average session | About a half-hour |
| Community | Comments ligados (feedback de portfólio) |
| Visibility | Draft → Restricted (link secreto para testers) → Public |

### 1.1 Estratégia de transparência (decisão do owner, 2026-11-25)

O owner não desenha a arte; a estratégia é **declarar e explicar o processo** na página e nos
devlogs. Transparência com processo explicado é bem recebida; o que a comunidade rejeita é
coisa genérica e escondida.

Regra: o texto tem que ser **exato**. A arte é colocada pixel a pixel por um agente de IA (sem
gerador de imagem), sob direção do owner, a partir de refs escolhidas por ele, e revisada frame a
frame. Nunca escrever só "desenhada à mão" sem dizer quem desenhou: isso seria enganar e
derruba a estratégia.

Bloco "How this game was made" (colar no fim da descrição e na seção de AI disclosure):
```
How this game was made
Design, story and art direction are mine: every rule, night, palette and reference was chosen
by me. The code was written with AI assistance (Claude). The pixel art was not made with an
image generator: it was placed pixel by pixel with AI assistance, following my art rules and
references, and every sprite and animation frame was reviewed and redone until it fit.
The devlogs show the process.
```
PT-BR:
```
Como este jogo foi feito
Design, história e direção de arte são meus: cada regra, noite, paleta e referência foi escolhida
por mim. O código foi escrito com assistência de IA (Claude). A pixel art não foi feita com
gerador de imagem: foi colocada pixel a pixel com assistência de IA, seguindo minhas regras de
arte e referências, e cada sprite e frame de animação foi revisado e refeito até encaixar.
Os devlogs mostram o processo.
```
Provas do processo para os devlogs: as refs estudadas (só citar/linkar, nunca repostar imagem
de terceiros), antes/depois de cada rodada de revisão, os relatórios do `pixel-art-reviewer`,
a paleta e o art bible, GIFs dos frames.

## 2. Embed HTML (versão web)

| Opção | Valor |
|---|---|
| Arquivo | `build/a-lamp-for-the-drowned-web.zip` (`make export-web`), marcar "This file will be played in the browser" |
| Viewport | 1280 x 720 (4x de 320x180). Alternativa: 960 x 540 (3x) para telas menores |
| Fullscreen button | ligado |
| Mobile friendly | desligado na v1 (precisa de controle por toque) |
| Automatically start on page load | desligado (clicar para jogar evita som alto de surpresa) |
| SharedArrayBuffer support | desligado: exportar com **Thread Support off** no preset Web do Godot (não precisa de SAB e roda em todo navegador) |
| Scrollbars | desligado |

Preset Web no Godot: renderer Compatibility; VRAM texture compression for Desktop; testar o
zip localmente (`python3 -m http.server` dentro de `build/web`) antes de subir.
Downloads: presets Windows (`.exe` + `.pck` zipados), macOS (`.zip`, avisar que não é assinado:
clicar com botão direito → Abrir), Linux (`.x86_64` zipado). Marcar a plataforma de cada
arquivo. Usar o **butler** (CLI do itch) para subir versões: `butler push build/web
<usuario>/a-lamp-for-the-drowned:web` (canais `web`, `windows`, `mac`, `linux`).

## 3. Imagens (todas desenhadas à mão, revisadas pelo loop da skill `pixel-art-16x16`)

Pixel art sempre ampliada em **escala inteira com nearest** (sem borrar). Nunca redimensionar
com interpolação suave.

| Peça | Tamanho | O que mostrar |
|---|---|---|
| Cover image (capa na listagem) | 630 x 500 (mínimo 315 x 250) | O farol à noite, facho cortando o escuro, vultos na água iluminados pela borda do facho, título em fonte pixel. É a peça mais importante: lê em miniatura |
| Screenshots (3-5) | 1280 x 720 ou 1920 x 1080 (4x / 6x do jogo) | 1) noite com o facho revelando vultos; 2) entardecer âmbar com o píer e a pesca; 3) navio sendo guiado; 4) página do diário / rádio; 5) amanhecer rosa com o cartão de estrelas. Sem HUD de debug |
| GIF principal (na descrição) | 640 x 360 (2x), 6-10 s em loop, leve (< 3 MB) | O facho girando e os vultos recuando: é o gancho dos primeiros 30 s |
| GIFs secundários | 640 x 360 | ritual de acender o farol; navio passando; vulto subindo do mar |
| Header/banner (topo da página) | largura 960 (altura livre, ~200-300) | Logotipo pixel "A Lamp for the Drowned" sobre o mar escuro com o farol |
| Background | imagem que repete ou cor sólida | Azul noite profundo da paleta do jogo; ondas sutis |
| Ícone do jogo (`icon.svg`/`.png`) | 256 x 256 (a partir de 32x32 desenhado, ampliado 8x) | Lâmpada do farol acesa |
| Social preview | 1200 x 630 | Igual à capa, mais largo (aparece em links de Twitter/Discord) |

Ficam em `production/itch/` (exportadas) com a fonte `.aseprite` em `assets/marketing/`.

## 4. Tema da página (Edit theme)

Montado com as cores da paleta final do jogo (atualizar quando o art bible fechar):
| Elemento | Cor (provisória) |
|---|---|
| Background | azul noite profundo (`#0e1424`) |
| Background 2 (caixa do texto) | azul ardósia (`#1b2438`) |
| Text | creme quente (`#e9dfc6`) |
| Links | âmbar da lâmpada (`#f2b545`) |
| Buttons | âmbar com texto escuro |
| Fonte | uma das fontes de serifa/mono do itch que combine com o pixel (testar "Lora" ou "Inconsolata"); títulos como imagem pixel |
| Layout | coluna de texto à esquerda, screenshots à direita |

## 5. Descrição (copiar e colar, ajustar quando o jogo existir)

```
[GIF: the beam sweeping the dark sea]

Seven nights alone in a lighthouse.
Keep the lamp lit, read what the last keeper left behind,
and decide who the light is really for.

The previous keeper, Nazário, left on the supply boat. The boat's manifest says otherwise.
Every night, shapes climb out of the sea toward your light.

★ ONE BEAM, TOO MANY NEEDS: aim the beam to hold back what comes from the dark
  and to guide the ships that need you. Every trip down the stairs is a bet.
★ OIL IS LIFE: fish at dusk, haul barrels, boost the beam when it matters.
★ SEVEN NIGHTS, ONE NEW THREAT EACH: moths on the lens, storms, fog, and the Tide.
★ A STORY YOU FIND: the logbook, the radio, bottles on the shore.
  Two endings, depending on how closely you listen.
★ Hand-drawn 16x16 pixel art, inspired by Brazilian coastal folklore.

Controls
  Move: WASD / arrows / left stick
  Interact (climb, fish, haul, wipe): E / A button
  Aim beam: move while in the lantern room
  Boost beam: hold Space / right trigger
  Log / pause: Esc / Start

Length: 20-30 minutes. Languages: English, Português (BR).

---
🇧🇷 Sete noites sozinho num farol. Mantenha a luz acesa, leia o que o último faroleiro
deixou para trás e decida para quem a luz realmente serve. Jogo inteiro em português.

Credits
  Design, story, art direction: <seu nome>
  Code and pixel art: made with AI assistance (see "How this game was made")
  Engine: Godot Engine (MIT license)
  Font: <nome da fonte> by <autor> (<licença>)
  Sound: <fontes / licenças>
```

## 6. Créditos e licenças obrigatórios

- **Godot**: incluir o aviso de licença MIT do Godot nos créditos do jogo (tela de créditos) e
  na página. Texto em `godotengine.org/license`.
- **Fontes**: só fontes com licença livre (OFL/CC0); créditos com nome, autor e licença.
- **Sons/música**: só CC0 ou com licença que permita; listar todos.
- **Eris Esra Character Template**: é só referência de estudo. Se algum sprite do jogo for
  **derivado** do template, a licença exige: jogo grátis → creditar e linkar
  `https://erisesra.itch.io/character-templates-pack` (texto: "Original character template
  created by Eris Esra"); jogo pago → crédito apreciado. Revender o template é proibido.
- **Refs de `design/art/refs/`**: nunca entram no jogo nem na página.
- Licença do próprio jogo: decidir (ex.: "All rights reserved" para a arte, código fechado ou
  MIT se quiser mostrar no GitHub do portfólio).

## 7. Checklist de lançamento

- [ ] Build web roda no Chrome, Firefox e Safari a partir do zip; som só começa depois do clique.
- [ ] Downloads testados em pelo menos 1 máquina por SO (ou marcados como "não testado").
- [ ] Idioma: detecta o do sistema, com troca no menu (EN/PT-BR); nenhum texto sem tradução
      (`make verify` + revisão do `locale/strings.csv`).
- [ ] Capa, 3-5 screenshots, GIF principal, banner, background e ícone prontos e revisados.
- [ ] Descrição, controles, duração, idiomas e créditos preenchidos; AI disclosure respondida e
      bloco "How this game was made" (§1.1) na página.
- [ ] Página em Restricted + 3-5 testers com o link secreto; corrigir o que reportarem.
- [ ] Publicar como Public; postar o 1º devlog no itch (o que é o jogo + GIF).
- [ ] Divulgar: r/IndieGaming, r/PixelArt (com o GIF), Twitter/Bluesky com #pixelart #indiedev
      #godotengine, servidores de Discord de pixel art e Godot. Linkar no portfólio pessoal.
- [ ] Depois do lançamento: responder comentários, anotar pedidos em `production/feedback.md`,
      planejar a 1ª atualização (ver "Grow later" no `game-brief.md`).

## 8. Devlogs no itch (cadência sugerida)

1. "Meet the keeper": o conceito + primeira arte do farol e do faroleiro.
2. "One beam": GIF do facho + como funciona a tensão do jogo.
3. "Folklore at sea": de onde vêm os afogados, referências caiçaras.
4. "Release": trailer/GIF, o que tem na v1.
5. Atualizações pós-lançamento.

Capturas para os devlogs vão em `production/devlog/` (fora do git).
