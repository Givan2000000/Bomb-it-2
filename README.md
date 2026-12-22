# Bomb It 2 — widescreen para Windows

Porte do jogo **Bomb It 2** (arquivo `.swf`, Flash/ActionScript 3) para rodar no **Windows** sem Flash Player, usando o emulador **[Ruffle](https://ruffle.rs)** (WebAssembly), em **16:9 (palco 780×450)**, até **4 jogadores**, com gráficos em alta resolução e controles adaptados para **gamepad e teclado** (inclusive os menus, que no jogo original só funcionam com mouse).

## Tecnologias

| Peça | Uso |
|---|---|
| **Ruffle 0.8.0** (`@ruffle-rs/ruffle`, fixado no `package.json`) | Emula o SWF (AS3) no navegador via WebAssembly + WebGL |
| HTML/JS puro (`src/app/`) | Carregador, painel de diagnóstico, ponte de controles (`bridge.js`) |
| Gamepad API + eventos sintéticos | Converte botões em teclado e mouse virtual para o Ruffle |
| **FFDec** (JPEXS) + `swf-src/` | Recompila as classes ActionScript alteradas dentro do SWF |
| **Electron** (`desktop/`) | Empacota tudo em uma pasta executável para Windows |
| Node.js ≥ 18 (`tools/*.mjs`) | Embute os dados e gera o pacote |
| Playwright + Chromium headless (`dev/headless/`) | Testes automatizados (opcional) |

## Estrutura

```
assets/1123.swf        jogo original 4:3 (fonte)
assets/1123-4p.swf     jogo recompilado: widescreen, 4 jogadores e correções (gerado por tools/build-swf.sh)
swf-src/               classes ActionScript modificadas (sobrepõem as do SWF original na compilação)
src/app/               index.html (carregador + diagnóstico) e bridge.js (Ruffle + controles + navegação por foco)
desktop/               main.js (Electron), LEIA-ME e .bat do pacote Windows
tools/build-swf.sh     recompila swf-src/ para assets/1123-4p.swf (precisa do FFDec)
tools/widen-maps.py    gera os dados de mapa alargados para o widescreen
tools/embed-assets.mjs gera build/app: copia o app e embute Ruffle (wasm) + SWF como data: URLs
tools/pack-windows.sh  gera dist/BombIt-Widescreen-Windows.zip (Electron + app)
docs/                  SCREENS.md (telas e coordenadas), HD_RENDER.md, MULTIPLAYER_4P.md, capturas
dev/headless/          testes Playwright (navegação por foco, fluxos de menu etc.)
build/ dist/           saídas geradas (não versionadas)
```

## Requisitos

- Node.js 18+ e npm.
- Para recompilar o SWF: Java e o **FFDec** (`ffdec-cli.jar`), apontado por `FFDEC_JAR`.
- Para gerar o pacote Windows: `curl`, `unzip` e `zip` (Linux/macOS/WSL/Git Bash).
- (Opcional) testes headless: `cd dev/headless && npm i @sparticuz/chromium playwright-core`.

## Executar localmente (navegador)

```bash
npm install
npm run serve        # gera build/app e serve em http://localhost:8080
```

Abra `http://localhost:8080/?auto=1` num Chromium/Chrome (`auto=1` pula a tela de entrada). Parâmetros úteis:
`?hd=1..3` (resolução dos gráficos desenhados em bitmap; **padrão 3** — `hd=4` falha com "Invalid BitmapData" no Ruffle 0.8.0 e deixa a tela cinza), `?q=low|medium|high|best` (qualidade), `?fps=N`, `?dbg=1` (mostra o painel de diagnóstico).
O renderizador `canvas` do Ruffle **não** funciona com este jogo (falta `BitmapData.draw`).

## Recompilar o SWF

```bash
FFDEC_JAR=/caminho/ffdec-cli.jar bash tools/build-swf.sh   # swf-src/ + assets/1123.swf -> assets/1123-4p.swf
```

Cuidado: classes grandes recompiladas a partir do código decompilado podem mudar o comportamento (ex.: `AbstractRobot.as` quebrou a coleta de itens). Altere só o necessário e teste no jogo.

## Gerar o pacote para Windows

```bash
npm install
bash tools/pack-windows.sh        # ou: npm run pack:windows
# saída: dist/BombIt-Widescreen-Windows.zip (~165 MB)
```

Extraia a pasta e abra `BombIt.exe` (tela cheia) ou `Jogar-janela.bat` (janela). F11 alterna tela cheia. O arquivo `bombit-log.txt` (ao lado do `.exe`) registra foco, gamepads vistos e erros. O Windows pode mostrar o aviso do SmartScreen (executável não assinado): *Mais informações → Executar assim mesmo*.

## Controles

| Entrada | Ação |
|---|---|
| D-pad / analógico esquerdo | Mover |
| A | Bomba e confirmar nos menus |
| **RT** | **Bomba relógio** (planta e, apertando de novo, detona; a bomba normal continua no A) |
| B | Voltar nos menus |
| Navegação por foco nos menus | D-pad move o destaque; A confirma |
| Analógico direito (ou LB + direcional) | Cursor virtual para telas sem foco; A/B/X clicam enquanto ativo |
| Start | Pausar (clica no botão PAUSE do jogo) |
| Select / Y | Alternar esquema de jogadores (1P/2P/3P/4P) |

Teclado: **P1** WASD + Espaço · **P2** setas + Enter · **P3** IJKL + O · **P4** TFGH + R (no modo 1P: setas + Espaço). **Bomba relógio:** P1 **E** · P2 **Ctrl direito** · P3 **U** · P4 **B** (P3/P4 só pelo controle). O mouse funciona normalmente nos menus.

## Estado atual

Veja [`PROJECT_STATUS.md`](PROJECT_STATUS.md) e o histórico em [`CHANGELOG.md`](CHANGELOG.md).

## Continuidade entre sessões

O projeto é desenvolvido em várias sessões/contas do Claude. As regras (commits, checkpoints, backup, segurança) estão em [`CLAUDE.md`](CLAUDE.md); estado e próxima tarefa em [`PROJECT_STATUS.md`](PROJECT_STATUS.md).

## Avisos

- `1123.swf` (Bomb It 2, © Spil Games / AGAME.COM) é conteúdo de terceiros fornecido pelo autor para uso pessoal; mantenha o repositório **privado**.
- Ruffle é licenciado sob MIT/Apache-2.0; Electron sob MIT.
