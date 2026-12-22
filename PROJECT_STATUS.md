# PROJECT_STATUS — Bomb It 2 widescreen (Windows)

Última atualização: 2026-12-22 · branch de trabalho: `arremesso` (antiga `fixing`; correções da bomba relógio e Select+Start já na `main`).
Este arquivo existe para que o trabalho continue em **outra sessão ou outra conta** sem depender de arquivos de uma conversa. Veja também [`docs/SCREENS.md`](docs/SCREENS.md), [`docs/HD_RENDER.md`](docs/HD_RENDER.md), [`docs/MULTIPLAYER_4P.md`](docs/MULTIPLAYER_4P.md).

## Trampolim do mapa Disco (2026-12-22; testado pelo autor, unido à `main`)

- Corrigido robô preso em bloco: o salto é cancelado se o destino tiver bloco. Testado no navegador (J1, cenário montado): destino bloqueado, destino livre e novo salto após cancelamento. Não testado: IA.

## Arremesso no RB (2026-12-22; falta o autor testar no Windows)

- **Uma só luva, a branca** (`BombShoes.as`): chuta a bomba ao empurrar e arremessa com **RB**. A luva vermelha foi removida a pedido do autor (demorava a aparecer).
- O RB arremessa a bomba à frente por cima do bloco (ou da sequência) até a primeira casa livre. Com um bloco logo depois da bomba, o chute não age. Empurrar **não** arremessa.
- A bomba **embaixo do robô** também é arremessada na direção do olhar: cai na primeira casa livre a partir de 2 casas à frente (se não houver, na vizinha). Testado no navegador (J1, para a direita).
- Teclas internas: J1 `Q`, J2 `Shift`, J3 `P`, J4 `Y`. A IA não arremessa.
- Testado no navegador (J1, cenário montado): arremessa soltando ou segurando a direção. Não retestados: chute em caminho livre, J2–J4.

## Estado atual

- Jogo recompilado (`assets/1123-4p.swf`) em **16:9 (palco 780×450)**, mapas de 23 colunas, **até 4 jogadores** e gráficos em alta resolução (`hd`, padrão **3**).
- Pacote para Windows (Electron + app web) gerado por `tools/pack-windows.sh`; testado pelo autor: abre, controles e navegação por foco funcionam.
- Ponte de controles (`src/app/bridge.js`): gamepads 1–4 → teclas, esquemas 1P/2P/3P/4P, cursor virtual, **navegação por foco nos menus** (reconhecimento de telas por leitura de pixels; no widescreen os menus ficam deslocados `UX=90` px em relação ao layout 600×450 original).

## Correções feitas nesta fase (detalhes no `CHANGELOG.md`)

- Navegação por foco restaurada no widescreen (deslocamento +90 px nas assinaturas e nos botões).
- Painel de diagnóstico (`#dbg`, fps/batimento) oculto por padrão (`?dbg=1` mostra).
- Luva ("Push the bomb"): a bomba empurrada agora para ao bater em um robô.
- Invencibilidade: duração de 10 s em tempo real, sem ser cancelada pela proteção de renascimento, brilho visível (`GlowFilter`) e segundo power-up sem efeitos duplicados.
- `hd` padrão 3: `hd=4` gera "Invalid BitmapData" no Ruffle 0.8.0 (tela cinza).

## Problemas conhecidos

- O brilho da invencibilidade agora é um `GlowFilter` (o `GradientGlowFilter` original não era desenhado pelo Ruffle); a aparência é diferente da original (aura externa colorida em vez de gradiente interno).
- `Game.frameRate` agora é medido em tempo de execução (ticks reais por segundo); só os tempos que passam por ele (moedas) ficam em segundos reais; a bomba relógio não tem limite de tempo. Tempos contados direto em ticks (estopim da bomba normal, roda-gigante `TurnTable`, etc.) continuam dependentes da velocidade do jogo.
- Renderizador `canvas` do Ruffle não funciona com este jogo (falta `BitmapData.draw`); `hd=4` falha.
- Classes grandes recompiladas a partir do código decompilado podem mudar o comportamento (`AbstractRobot.as` quebrou a coleta de itens); recompile só o necessário e teste.
- Menus do jogo só aceitam mouse; sem foco reconhecido dependem do cursor virtual. "MORE GAMES" e AGAME.COM tentam abrir sites externos.
- Pausa só existe como botão de mouse na tela (60,416); não há tecla de pausa no jogo.
- Telas ainda não mapeadas: vitória/próxima fase e entrada de nome no ranking.
- Scripts em `dev/headless/` precisam de um servidor local (`dev/headless/with-server.sh`) e são lentos em Chromium headless por software (~5 fps).

## Decisões técnicas

- **Ruffle 0.8.0** com WebAssembly "vanilla" (sem extensões) forçado; tudo embutido em `data:` URLs (`data/wasm.js`, `data/swf.js`), sem fetch/XHR de arquivos locais.
- **`forceScale: true`**: o jogo define `NO_SCALE`; sem isso o Ruffle desenha pequeno no centro e as coordenadas sintéticas ficam erradas.
- **Entrada**: o Ruffle escuta teclado em `window` e ponteiro no `<canvas>` (`pointer*`). Eventos sintéticos funcionam se tiverem `code`+`key`+`keyCode`, o ponteiro for precedido de `pointerenter`, `setPointerCapture` for neutralizado e as coordenadas usarem o retângulo real do palco.
- **Leitura de pixels** para reconhecer telas: `preserveDrawingBuffer: true` no `getContext`, miniatura 150×112 do palco; só nos menus (para ao detectar a partida).
- **Esquemas de teclas**: 1P = setas + Espaço (WASD não move); 2P = J1 WASD + Espaço, J2 setas + Enter; 3P/4P = IJKL+O e TFGH+R.
- **Widescreen**: `tools/widen-maps.py` alarga os mapas de 17 para 23 colunas (6 inseridas ao redor do bloco central); fundos alargados por `wideBitmap/wideMirror` em `UiManager.as`.
- **Tempo real vs. quadros**: a lógica do jogo roda por `ENTER_FRAME` (o SWF declara 120 fps e o código pede 1000); durações em segundos devem usar `getTimer()`.
- **Pacote Windows**: Electron serve `web/` em `127.0.0.1` (porta aleatória) e abre com `?auto=1&hd=3`; desliga `navigator.gpu` (força WebGL).

## Próximas tarefas sugeridas

1. Validar o brilho novo na máquina do autor (duração de 10 s e visual); ajustar cores/espessura se quiser.
2. Decidir se os demais efeitos baseados em quadros devem passar para tempo real.
3. Mapear telas de vitória/próxima fase e entrada de nome no ranking.
4. Testar 3P/4P com gamepads reais e revisar P3/P4 na escolha de personagem e no placar.
