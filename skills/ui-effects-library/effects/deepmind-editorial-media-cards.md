# DeepMind Editorial Media Cards (Color-Grade Hover + Recorte Poligonal `:has()` + Escala Obsidian)

**Inspiração:** `https://deepmind.google` e `https://deepmind.google/models/veo/` (`.card--promo`, `.scale-on-hover`, `<abc-canvas>`)  
**Tags:** `cards`, `video`, `hover`, `editorial`, `dark-mode`, `clip-path`, `css-has`, `webgl-poster`, `google`

## Quando usar
- Vitrines de vídeo, portfólios audiovisuais, galerias de demos de IA, blogs de pesquisa ou páginas de produto com cards clicáveis que tocam vídeo/shader em loop
- Projetos dark-mode que querem fugir do preto chapado `#000000` ou do cinza azulado clichê do Tailwind (`slate-900`), adotando a escala **Obsidian Matte** do Google DeepMind

## Por que funciona (regras técnicas chave)
- **Escala Obsidian Matte do DeepMind:** em vez de sombras pesadas, a hierarquia inteira é construída por 5 degraus frios de grafite:
  - Canvas base: `#121317`
  - Card nível 1: `#18191d`
  - Card nível 2 / hover: `#212226`
  - Superfície elevada / pílulas: `#2f3034`
  - Linhas hairline: `rgba(230, 234, 240, 0.06)` (sutil) e `rgba(230, 234, 240, 0.12)` (contorno), com cantos generosos de `24px` nos cards e `36px` nos carrosséis hero.
- **Micro Color-Grade Cinematográfico no Hover:** em vez de apenas dar zoom na imagem/vídeo ou jogar um overlay preto por cima, o DeepMind aplica simultaneamente `transform: scale3d(1.05, 1.05, 1)` e `filter: contrast(1.05) brightness(0.975)` em `0.35s ease-in-out`. Esse leve aumento de contraste com `-2.5%` de brilho dá aspecto de película fotográfica mais densa e rica ao passar o mouse.
- **Recorte Poligonal Inteligente de Hitbox (`:has()` + `clip-path`):** quando o card inteiro é um link (`<a class="card__overlay-link">`), mas possui botões internos de `Mute`/`Pause` no canto inferior direito, o CSS detecta automaticamente `:has(.media-video-controls)` e recorta um degrau de `120px × 72px` no `clip-path: polygon(...)` do link! Assim o clique nos controles de vídeo nunca dispara a navegação do card sem precisar de `stopPropagation()` frágil.
- **Governança de GPU em Canvases/Vídeos (`hibernate` + Poster Eager):** todo canvas generativo renderiza primeiro uma `<picture class="poster">` instantânea (zero CLS), hidrata em `requestIdleCallback` e pausa o loop (`IntersectionObserver`) quando sai da tela ou em `prefers-reduced-motion`.

## Prompt pronto

```text
Construa uma grade/carrossel de cards editoriais de mídia usando a estética Obsidian Matte e as micro-interações do site deepmind.google:

- Paleta de superfícies: fundo da página `#121317`, cards em `#18191d` (hover sutil `#212226`), texto principal `#f8f9fc`, texto secundário `#b2bbc5`, bordas hairline `1px solid rgba(230, 234, 240, 0.08)` e `border-radius: 24px` (`36px` em destaques full-bleed).
- Tipografia limpa com pesos intermediários (`font-weight: 450–500`), `letter-spacing: -0.01em` nos títulos e `text-wrap: pretty`.
- Container de mídia (`aspect-ratio: 16/9` ou `4/3`, `overflow: hidden`, `border-radius: 16px` ou herdado do card): no hover do card, aplique na imagem/vídeo/canvas `transform: scale3d(1.05, 1.05, 1)` combinado com micro color-grading `filter: contrast(1.05) brightness(0.975)` (`transition: transform 0.35s ease-in-out, filter 0.35s ease-in-out`).
- Para cards clicáveis que tenham controles de vídeo (`Play/Pause` ou `Mute`) no canto inferior direito, use `.card:has(.video-controls) .card-overlay-link` com `clip-path: polygon(0 0, 100% 0, 100% calc(100% - 72px), calc(100% - 120px) calc(100% - 72px), calc(100% - 120px) 100%, 0 100%)` para liberar fisicamente a área de clique dos botões.
- Pause automaticamente vídeos/canvases fora da viewport via `IntersectionObserver`.
```

## Referências técnicas observadas
- **Sites originais:** `https://deepmind.google` e `https://deepmind.google/models/veo/`
- **Curva de expansão de palco no scroll (`.scroller`):** `scale(calc(0.75 + 0.25 * var(--scroller-expand, 0)))` com `transition: transform 1s cubic-bezier(0.22, 1, 0.36, 1)`.
