# Google Labs Polar Wheel Arc Carousel & Category Morph (Carrossel em Arco Gigante + Re-Theming Editorial)

**Inspiração:** `https://labs.google` (seção *"Be the first to experiment"*, `.home-carousel__circle` + `app-shapes-bg`)  
**Tags:** `carrossel`, `cards`, `drag`, `arco-polar`, `temas`, `mix-blend-mode`, `editorial`, `video-hover`, `google`

## Quando usar
- Vitrines de projetos, experimentos, produtos, cases de portfólio ou coleções criativas (5 a 12 itens)
- Páginas que querem fugir completamente do carrossel horizontal reto e previsível, criando a sensação de girar uma roda física gigante com o mouse/dedo

## Por que funciona (regras técnicas chave)
- **Geometria de Roda Gigante Virtual (`R = 1650px` a `4250px`):** os cards (`370px × 560px`, `border-radius: 26px`) são posicionados ao longo da borda superior de um círculo invisível colossal (`3300px` no tablet, `8500px` no desktop) em passos angulares de `10deg`:
  - `x = R + R * Math.sin(θ)`
  - `y = R - R * Math.cos(θ)`
  - `transform: translate(-50%, -50%) translate(x, y) rotate(i * 10deg)`
  - Navegar para o card `k` ou arrastar na horizontal gira apenas o container `.home-carousel__circle` por `rotate(-k * 10deg)`, mantendo o card ativo perfeitamente reto (`0deg`) no topo do arco enquanto os vizinhos inclinam naturalmente (`±10deg`, `±20deg`) e descem pelas laterais!
- **Crossfade Imagem → Vídeo no Hover:** cada card exibe uma capa estática nítida (`z-index: 1; transition: opacity 0.3s ease-in-out`) que vai a `opacity: 0` no `:hover` / `:focus-within`, revelando o `<video>` em autoplay por baixo sem trancos.
- **Re-Theming Global + Formas Flutuantes Compostas (`animation-composition: add`):** trocar a categoria (`Create` `#ffbdf9`, `Develop` `#48f08b` sobre `#232323`, `Learn` `#5e9bff`, `Explore` `#fcc934` sobre base pedra quente `#F3EFEA`) transiciona o fundo da página em `0.7s cubic-bezier(0.65, 0, 0.35, 1)`, enquanto formas geométricas gigantes atrás do texto combinam 3 loops senoidais não-harmônicos (`1×`, `1.83×`, `1.45×`) com `animation-composition: add` e títulos em `#fff` com `mix-blend-mode: difference` invertem automaticamente onde cruzam as formas!

## Prompt pronto

```text
Crie uma seção showcase com "Giant-Radius Polar Wheel Arc Carousel" e filtro dinâmico de categorias inspirado no site labs.google:

- Estética base editorial tátil: superfície quente `#F3EFEA` com texto `#323232` (transicionando suavemente o tema da seção em `0.7s cubic-bezier(0.65, 0, 0.35, 1)` ao clicar nas pílulas de categoria, ex.: Mint Dark `#232323` + `#48f08b`, Pink `#FFF1FE` + `#ffbdf9`, Sky `#EFF5FF` + `#5e9bff`, Gold `#FFF4EE` + `#fcc934`).
- Posicione os cards (`~350px × 520px`, `border-radius: 26px`) ao redor do topo de uma roda virtual gigante de raio `R = 2400px` (desktop) / `1400px` (mobile), separados por `STEP_DEG = 10deg`:
  - Posição de cada card `i`: `x = R * Math.sin(rad)`, `y = R - R * Math.cos(rad)` a partir do zênite da roda, com `rotate(${i * 10}deg)`.
- Permita arrastar com `pointerdown`/`pointermove` (`cursor: grab` -> `grabbing`, convertendo `deltaX` em graus `(deltaX / R) * (180 / Math.PI)`) e faça snap suave ao card mais próximo com `cubic-bezier(0.22, 1, 0.36, 1)`, além de clique direto nos cards laterais para centralizá-los.
- Nos cards, implemente crossfade suave (`0.3s`) da imagem de capa para vídeo/preview animado no hover (e automaticamente no card central em telas touch).
- No fundo (`z-index: -1`), adicione 2–3 formas geométricas vetoriais grandes flutuando com `animation-composition: add` (durações primas `11s`, `16s`, `20s` para X, rotação e Y) e aplique `mix-blend-mode: difference` com cor `#ffffff` no título display caso cruze as formas.
```

## Referências técnicas observadas
- **Site original:** `https://labs.google` (`section.home-carousel__container > .home-carousel__circle`, `app-shapes-bg`).
