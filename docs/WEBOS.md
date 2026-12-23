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
