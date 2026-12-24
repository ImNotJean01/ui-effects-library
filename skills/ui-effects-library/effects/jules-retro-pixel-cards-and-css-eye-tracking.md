# Jules 8-Bit Editorial Cards & Zero-JS `:has()` Eye Tracking (Cantos Pixelados `clip-path` + Sombra Halftone + Olhar Reativo CSS)

**Inspiração:** `https://jules.google` (cards de Capabilities, Workflow Steps, Pricing e mascote central `/squid.png`)  
**Tags:** `cards`, `clip-path`, `halftone`, `dither`, `css-has`, `zero-js`, `retro`, `pixel-art`, `easter-egg`, `google`

## Quando usar
- Grids de features (4 quadrantes ao redor de uma ilustração/produto central), cards de preço, code showcases ou landing pages com personalidade forte (zero cara de template Shadcn/SaaS padrão)
- Quando você quer profundidade tátil **sem usar `box-shadow` borrado nem `border-radius` convencional**

## Por que funciona (regras técnicas chave)
1. **Cantos chanfrados em degraus de pixel via `clip-path: polygon(...)`:**
   - Em vez de imagens de borda pesadas, `.rounded-pixel-sm` recorta um polígono de **12 vértices** com degrau de `10px` nos 4 cantos (e `.rounded-pixel-lg` usa **20 vértices** com degrau duplo `10px`/`20px`), funcionando em qualquer largura/altura responsiva!
   - Em badges pequenos (`Pro` / `Ultra`), o recorte de 1 pixel nos cantos é feito apenas colando 4 quadradinhos absolutos `3px × 3px` da cor do fundo nos 4 vértices.
2. **Sombra dura em retícula Halftone Dither (zero blur):**
   - Atrás do card principal (`bg-[#130825]`), um bloco deslocado (`-bottom-4 left-4`) preenchido com SVG inline de pontinhos escalonados (`#784fcf`, `background-size: 1.4em`) cria elevação gráfica estilo impressão risograph / 8-bit editorial.
3. **Olhar do Mascote Seguindo o Card em Hover com ZERO JavaScript (`:has()`):**
   - O container pai monitora qual dos 4 cards ao redor está em `:hover` usando seletores CSS `:has()` puros e move a pupila pixelada central (`.squid-eye`, `12×12px`, `transition: 200ms cubic-bezier(0.4, 0, 0.2, 1)`) na direção exata daquele quadrante:
     - Card superior-esquerdo em hover → `translate: -8px -8px`
     - Card superior-direito em hover → `translate: 8px -8px`
     - Card inferior-esquerdo em hover → `translate: -8px 4px`
     - Card inferior-direito em hover → `translate: 8px 8px`
   - Inclui ainda uma zona invisível de Easter Egg (`.brain-trigger:hover`) que faz saltar um balão inclinado (`rotate(30deg) scale(0.75) -> rotate(0) scale(1)`).

## Prompt pronto

```text
Construa uma seção de 4 cards de features dispostos em 2×2 ao redor de um mascote/elemento central usando o sistema visual "8-Bit Editorial + Zero-JS :has() Eye Tracking" inspirado no site jules.google:

1. Geometria de cantos pixelados (sem border-radius e sem box-shadow blur):
   - Aplique nos cards `clip-path: polygon(0 calc(100% - 10px), 10px calc(100% - 10px), 10px 100%, calc(100% - 10px) 100%, calc(100% - 10px) calc(100% - 10px), 100% calc(100% - 10px), 100% 10px, calc(100% - 10px) 10px, calc(100% - 10px) 0, 10px 0, 10px 10px, 0 10px)`.
   - Posicione atrás de cada card (ou card de destaque) uma sombra deslocada (`translate(-12px, 12px)`) preenchida com padrão SVG repetido de retícula halftone/dither (`#784fcf` sobre `#1d0245`) com o mesmo `clip-path`.
2. Rastreamento direcional com CSS `:has()` puro (zero JS):
   - No wrapper geral da seção, detecte o `:hover` de cada quadrante (`.card-tl`, `.card-tr`, `.card-bl`, `.card-br`) via `:has()` para revelar e deslocar o ponto de luz/pupila do elemento central (`transition: 200ms cubic-bezier(0.4, 0, 0.2, 1)`):
     - `:has(.card-tl:hover) .pupil { opacity: 1; scale: 1; translate: -8px -8px; }`
     - `:has(.card-tr:hover) .pupil { opacity: 1; scale: 1; translate:  8px -8px; }`
     - `:has(.card-bl:hover) .pupil { opacity: 1; scale: 1; translate: -8px  6px; }`
     - `:has(.card-br:hover) .pupil { opacity: 1; scale: 1; translate:  8px  8px; }`
   - Adicione uma zona secreta de hover sobre o elemento central que revela um badge/easter-egg entrando de `rotate(25deg) scale(0.75) opacity: 0` para `rotate(0deg) scale(1) opacity: 1`.
```

## Referências técnicas observadas
- **Site original:** `https://jules.google` (`index.ly5R4s0Y.css` — `.rounded-pixel-sm`, `.rounded-pixel-lg`, `.pattern-square-light`, `Capabilities.XuWWWfyn.js`).
