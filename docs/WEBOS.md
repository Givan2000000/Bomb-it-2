# Porte para LG webOS TV (alvo: webOS 10.3.1) — branch `webos`

## Etapa atual: pacote de teste (app web + Ruffle)
Não é nativo e usa emulador. Serve para testar na TV o desempenho e o gamepad. Controles iguais aos do Windows.

    npm install && bash tools/pack-webos.sh     # gera dist/*.ipk

Instalação: app "Developer Mode" na TV (Dev Mode Status e Key Server ligados) e `ares-install`, ou webOS Dev Manager.
Ainda **não testado em TV**.

## Caminhos para nativo (a decidir)
| Caminho | Emulador | Trabalho | Observação |
|---|---|---|---|
| Ruffle nativo (Rust, SDL2 + OpenGL ES) | sim | médio/grande | não encontrei porte pronto para webOS; controles e menus do `bridge.js` teriam de ser refeitos |
| Reescrita em C++/SDL2 + OpenGL ES 2 | não | muito grande | ~30 mil linhas de ActionScript descompilado (105 arquivos em `actionSprite`), mais extração dos gráficos e sons |

## Decisão (2026-12-23): reescrita nativa em C++/SDL2, sem emulador
Código em `native/`; compilar e empacotar: `bash native/build-webos.sh` (baixa o SDK ARM; gera `dist/com.givan.bombit2.native_*.ipk`).

**Etapa 1 (feita, não testada em TV):** um mapa fixo em formas simples, até 4 gamepads, mover, bomba (A), arremesso (RB, sem precisar da luva), caixas, explosão, morte e reinício; Select+Start fecha.

**Falta:** gráficos e sons originais, menus, IA, itens, chute, temas/mapas, modos, placar. Velocidade, pavio e alcance são aproximados: conferir com o ActionScript.
