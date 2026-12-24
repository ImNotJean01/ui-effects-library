# Arts & Culture Fanning Hero Deck & Stationary-Notch Color Scrubber (Baralho que Abre Lateralmente + Filtro Cromático Deslizante)

**Inspiração:** `https://artsandculture.google.com` (Hero deck de 4 cards `/` + Explorador de Paleta `/color`)  
**Tags:** `hero`, `cards`, `deck`, `hover`, `css-has`, `color-picker`, `filtro`, `galeria`, `expo-out`, `google`

## Quando usar
- Hero sections de coleções, categorias visuais, portfólios de fotografia/design ou vitrines editoriais (3 a 5 pilares principais)
- Galerias filtráveis por cor, humor, tema ou estação onde pílulas comuns de texto não têm apelo visual

## Por que funciona (regras técnicas chave)
1. **Baralho Escalonado que "Abre Espaço" via Seletores de Irmãos (`cubic-bezier(0.19, 1, 0.22, 1)`):**
   - Quatro cards verticais sobrepostos em alturas escalonadas (ex.: `354px`, `391px`, `454px` central, `391px`, `border-radius: 8px`) formam uma vitrine compacta no centro da Hero.
   - Ao passar o mouse em qualquer card fora do centro, **todos os irmãos à esquerda abrem `-113px` e todos os irmãos à direita abrem `+113px`** usando `transition: transform 500ms cubic-bezier(0.19, 1, 0.22, 1)` (curva Expo Ease-Out agressiva na saída e longuíssima na frenagem!), enquanto a arte interna do card em foco faz zoom `scale3d(1.1, 1.1, 1)` ao longo de `1000ms` — zero reflow e sensação física de folhear quadros em uma galeria!
2. **Barra Espectral onde a Paleta Inteira Desliza até o Entalhe Fixo (`/color`):**
   - Em vez de mover uma setinha embaixo de uma barra de cores parada, o Arts & Culture deixa um **entalhe triangular branco fixo cravado em `left: 50%`** cortando a base da faixa de `58px`.
   - Clicar ou arrastar (`cursor: ew-resize`) em qualquer cor faz **a faixa inteira de blocos cromáticos deslizar horizontalmente** (`1000ms cubic-bezier(0.19, 1, 0.22, 1)`) até centralizar a cor escolhida exatamente sobre o triângulo branco, enquanto os cards da grade abaixo sobem suavemente (`translate3d(0, 20px, 0) → 0`)!

## Prompt pronto

```text
Implemente dois componentes de vitrine cultural inspirados no site artsandculture.google.com:

1. Hero Deck Escalonado com Abertura Lateral de Irmãos (CSS `:has()` + `~`):
   - Monte um deck centralizado de 4 ou 5 cards verticais (`border-radius: 8px–12px`, `overflow: hidden`) levemente sobrepostos (`margin-inline: -32px`) e com alturas escalonadas em degraus (o card central mais alto).
   - Use a curva `cubic-bezier(0.19, 1, 0.22, 1)`:
     - `.card { transition: transform 500ms cubic-bezier(0.19, 1, 0.22, 1); }`
     - Quando um `.card` estiver em `:hover`, desloque os irmãos anteriores (`:has(~ .card:hover)`) em `translate3d(-96px, 0, 0)` e os irmãos seguintes (`.card:hover ~ .card`) em `translate3d(96px, 0, 0)` para abrir a vitrine completamente sem quebrar o layout.
     - Aplique na imagem interna `transition: transform 1000ms cubic-bezier(0.19, 1, 0.22, 1)` com `scale3d(1.1, 1.1, 1)` no hover e scrim inferior `linear-gradient(to top, rgba(0,0,0,0.6) 0%, transparent 50%)`.
2. Barra de Filtro Cromático com Entalhe Central Fixo:
   - Container `height: 56px; overflow: hidden; position: relative` com um ponteiro triangular fixo na base central (`left: 50%`, apontando para cima na cor de fundo da página).
   - Renderize os blocos de cor lado a lado em uma trilha flexível que desliza via `transform: translate3d(calc(50% - (activeIndex + 0.5) * swatchWidth), 0, 0)` em `800ms cubic-bezier(0.19, 1, 0.22, 1)`, centralizando sempre a cor selecionada sobre o entalhe fixo.
```

## Referências técnicas observadas
- **Sites originais:** `https://artsandculture.google.com` (Hero deck `.gRX0ve`, `.NQwUHc`) e `https://artsandculture.google.com/color` (`.ngZVsd`, `ul.H63sIe`).
