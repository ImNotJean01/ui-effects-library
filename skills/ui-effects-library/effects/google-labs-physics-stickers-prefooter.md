# Google Labs Falling Physics Stickers Pre-Footer (Adesivos Geométricos com Física 2D e Colisão no Rodapé)

**Inspiração:** `https://labs.google` (`app-falling-elements` / `.pre-footer-shapes`)  
**Tags:** `footer`, `pre-footer`, `fisica-2d`, `drag-and-drop`, `interativo`, `svg`, `stickers`, `playful`, `google`

## Quando usar
- Pré-footers e rodapés de landing pages criativas, estúdios, produtos jovens, portfólios ou páginas de comunidade/newsletter
- Para transformar o final da página (normalmente a área mais morta de qualquer site) em uma recompensa interativa memorável onde o visitante passa segundos brincando com os elementos

## Por que funciona (regras técnicas chave)
- **O próprio divisor do footer vira "chão físico":** uma linha hairline (`1px solid var(--gl-color-border)`) separa o pré-footer do rodapé, e os adesivos SVG gigantes (`trevo/clover` `#fcc934`, `hexágono` `#48f08b`, `círculo` `#5e9bff`, `quadrado macio` `#ffbdf9`, `folha` `#ff8c67`) caem por gravidade real quando a seção entra na viewport, quicam levemente, colidem entre si e empilham exatamente sobre essa linha de `1px`!
- **Entrada coreografada antes da queda:** cada forma entra com `@keyframes svg-shape-enter` (saindo de leve blur + escala reduzida com stagger `70ms * var(--i)`) já conectada ao motor de corpos rígidos 2D.
- **Arraste físico (`cursor: grab` → `grabbing`):** clicar e arrastar qualquer adesivo aplica velocidade/impulso real no corpo físico, arremessando e empurrando as formas vizinhas com rotação natural em radianos (`transform: translate3d(Xpx, Ypx, 0) rotate(Rrad)`).
- **Performance limpa em DOM + SVG (sem Canvas embaçado):** a física roda apenas matemática 2D leve (Matter.js ou solver Verlet/impulso customizado de ~120 linhas) atualizando `transform` nos próprios elementos SVG vetoriais, mantendo nitidez infinita em qualquer zoom/DPR.

## Prompt pronto

```text
Crie uma seção de Pré-Footer interativa com "2D Rigid-Body Falling & Draggable SVG Stickers" inspirada no rodapé do site labs.google:

- Layout: título grande e CTAs centralizados na metade superior da seção (`min-height: 520px; position: relative; overflow: hidden`), terminando em uma borda inferior hairline de `1px` que serve visualmente e fisicamente como o chão onde as formas pousam antes do Footer.
- Crie 6 a 9 formas geométricas vetoriais grandes (`90px` a `170px`: trevo de 4 folhas arredondado, hexágono de cantos macios, círculo, pílula e folha orgânica) nas cores vibrantes `#48f08b`, `#ffbdf9`, `#5e9bff`, `#fcc934` e `#ff8c67`.
- Quando a seção entrar na viewport (`IntersectionObserver`), solte as formas do topo com stagger de `70ms` usando física 2D de corpos rígidos (gravidade suave, restituição/quique `~0.35`, fricção angular, paredes invisíveis nas laterais e chão alinhado à borda inferior, mais colisão corpo-a-corpo).
- Permita que o usuário segure, arraste e arremesse qualquer forma com mouse ou touch (`cursor: grab`, `.is-dragging { cursor: grabbing }`), transferindo a velocidade do ponteiro ao soltar para derrubar e empurrar as formas empilhadas.
- Sincronize posições a 60fps aplicando apenas `transform: translate3d(x, y, 0) rotate(angleRad)` nos elementos SVG, pausando o loop quando o sistema entrar em repouso (`sleeping`) e reativando ao interagir ou redimensionar.
```

## Referências técnicas observadas
- **Site original:** `https://labs.google` (`app-falling-elements`, `.pre-footer-shapes__inner`).
