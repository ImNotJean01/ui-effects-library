# Google Design Scroll Theme Morphing & Collapsing Exclusion Nav (Troca Global de Paleta no Scroll + Menu Ponto Óptico)

**Inspiração:** `https://design.google` e `https://design.google/library/google-ai-era-visual-identity`  
**Tags:** `scroll`, `theming`, `editorial`, `navbar`, `mix-blend-mode`, `exclusion`, `minimalista`, `transicao`, `google`

## Quando usar
- Revistas digitais, portfólios de direção de arte, blogs long-form, case studies ou landing pages divididas em "capítulos" com atmosferas diferentes
- Quando você quer alternar entre capítulos escuros, creme quentes e coloridos sem cortes secos entre seções, mantendo uma navegação fixa ultra-minimalista que nunca perde contraste sobre vídeos ou fundos claros/escuros

## Por que funciona (regras técnicas chave)
- **Tokens semânticos mutáveis no `<body>`:** todos os componentes da página consomem apenas 4 variáveis (`--theme-background`, `--theme-surface`, `--theme-foreground`, `--theme-accent`). Um `IntersectionObserver` troca esses tokens conforme o capítulo entra em foco, e o `body` interpola tudo simultaneamente em `400ms cubic-bezier(0, 0, 0.25, 1)`:
  - *Capítulo Dark Quente:* bg `#12110c`, surface `#32302a`, fg `#ffffff`, accent `#fae366` (amarelo manteiga)
  - *Capítulo Creme Editorial:* bg `#fdfdf5`, surface `#f1f1ea`, fg `#10120e`, accent `#386a1f` (verde floresta)
  - *Capítulo Artigo Custom:* bg `#000000`, surface `#ffecf0`, fg `#ffffff`, accent `#ffd9e2`
- **Navegação fixa com `mix-blend-mode: exclusion`:** tanto o wordmark no canto superior esquerdo quanto os botões no canto superior direito são pintados em `#ffffff` puro com `mix-blend-mode: exclusion` — invertendo opticamente de forma automática sobre creme `#fdfdf5`, carvão `#12110c` ou vídeos full-bleed!
- **Colapso dos botões em um único Ponto de `24px`:** ao rolar para baixo, os botões `Search` e `Menu` deslizam para `right: 0` e encolhem juntos para uma única bolinha branca de `24px × 24px` (`border-radius: 16px; background: #fff`) com `transition: width 0.4s cubic-bezier(0, 0.4, 0.1, 1), right 0.4s cubic-bezier(0, 0.4, 0.1, 1)` — reexpandindo (`width: 64px`, `right: 80px`) ao passar o mouse ou rolar para cima!

## Prompt pronto

```text
Implemente o sistema "Scroll-Orchestrated Global Theme Morphing + Exclusion Collapsing Dot Nav" inspirado no site design.google:

1. Sistema de Capítulos Cromáticos no Scroll:
   - Defina no `body` `background-color: var(--theme-background); color: var(--theme-foreground); transition: background-color 400ms cubic-bezier(0, 0, 0.25, 1), color 400ms cubic-bezier(0, 0, 0.25, 1)`.
   - Observe cada `<section data-theme="...">` com `IntersectionObserver` (`threshold: 0.35`) e atualize no `document.body.style` as paletas editoriais (ex.: Dark Quente `#12110c` / accent `#fae366` <-> Creme `#fdfdf5` / texto `#10120e` / accent `#386a1f`). Evite `box-shadow` nos cards; trabalhe apenas contraste figura-fundo.
2. Chrome Fixo com Inversão Óptica e Colapso em Ponto:
   - Posicione o logo fixo à esquerda e os controles (`Busca` + `Menu`) fixos à direita com `color: #fff; mix-blend-mode: exclusion; z-index: 50`.
   - Quando o usuário rolar para baixo (`scrollY > 80` e direção descendente), colapse os controles da direita sobre o mesmo ponto (`right: 0; width: 24px; height: 24px; border-radius: 999px; background: #fff`, ocultando os ícones internos).
   - Ao passar o mouse sobre o ponto de `24px` ou rolar para cima, reexpanda suavemente os botões (`transition: width 400ms cubic-bezier(0, 0.4, 0.1, 1), right 400ms cubic-bezier(0, 0.4, 0.1, 1)`).
```

## Referências técnicas observadas
- **Sites originais:** `https://design.google` e `https://design.google/library/google-ai-era-visual-identity` (`.Navigation_nav__button-menu`, `.Navigation_nav__button-search`).
