# Google Design Editorial Grid & Square-to-Circle Morph (Grid Suíço `1/24vw` + Miniatura Quadrado→Círculo em `165ms`)

**Inspiração:** `https://design.google` (`EntityList`, `Roboto Flex 120%`, `.Card_card_chip` e `.AudioVisualizer`)  
**Tags:** `grid`, `editorial`, `tipografia`, `cards`, `hover`, `shape-morph`, `swiss-design`, `roboto-flex`, `google`

## Quando usar
- Listagens de artigos, arquivos de projetos, seções de "Leia também", índices de portfólio ou páginas de estúdio de design
- Quando você quer que uma lista de conteúdo pareça uma revista impressa contemporânea em vez de um grid genérico de 3 cards iguais com sombrinha

## Por que funciona (regras técnicas chave)
- **Proporção arquitetônica `1/24` da viewport (`4.1667vw`):** margens laterais e gaps usam `max(4.1666667vw, 32px)` (`60px` em telas `1440px`), dividindo cada item de arquivo em `66.67%` para tipografia generosa à esquerda e `33.33%` para uma miniatura `aspect-ratio: 1` perfeitamente quadrada à direita.
- **Morfismo seco Quadrado → Círculo (`165ms`):** em repouso, a miniatura `1:1` tem cantos `0px` retos e arquitetônicos (`border-radius: 0`). No hover ou foco de teclado da linha, a imagem vira um **círculo perfeito (`border-radius: 50%`) em rápidos `165ms cubic-bezier(0, 0, 0.2, 1)`** enquanto o título acende instantaneamente na cor de destaque (`var(--theme-accent)`). Simples, geométrico e inesquecível.
- **Tipografia Wide (`font-stretch: 120%` + `font-weight: 800`):** títulos usam `Roboto Flex` alargada em `120%` com peso `800` e escala fluida linear entre `768px` e `1920px` (`calc(32px + 28 * (100vw - 768px) / 1152)`), contrastando com eyebrows pequenos em caixa alta (`14px`, `letter-spacing: 0.5px`, `color: var(--theme-accent)`).
- **Pílulas com Inversão de Polaridade (`2px solid`):** tags e botões de controle de carrossel usam borda grossa `2px solid var(--theme-foreground)` (`border-radius: 100px`) que invertem fundo e texto no hover (`0.25s cubic-bezier(0, 0.4, 0.2, 1)`).

## Prompt pronto

```text
Construa uma seção editorial de projetos/artigos usando o sistema "Architectural 1/24vw Grid + Square-to-Circle Thumbnail Morph" inspirado no site design.google:

- Container com `max-width: 1920px`, `padding-inline: max(4.1667vw, 32px)` e grade de 2 colunas no desktop com `gap: max(4.1667vw, 32px)` (sem bordas de caixa nem drop-shadows nos cards).
- Cada item divide seu espaço interno em `2/3` texto à esquerda e `1/3` imagem `aspect-ratio: 1 / 1` à direita:
  - Eyebrow superior: `13px–14px`, `uppercase`, `font-weight: 500`, `letter-spacing: 0.04em`, `color: var(--theme-accent)`.
  - Título: fonte variável expandida (`Roboto Flex` com `font-stretch: 120%`, `font-weight: 800`, `line-height: 1.2`, `letter-spacing: -0.5px`), transicionando cor para `var(--theme-accent)` no hover do card.
  - Miniatura `1:1`: `border-radius: 0; overflow: hidden; transition: border-radius 165ms cubic-bezier(0, 0, 0.2, 1)`. No `:hover` ou `:focus-visible` do link, transforme `border-radius` em `50%` (círculo perfeito).
- Para pílulas de categoria e botões de navegação, use `border: 2px solid currentColor; border-radius: 100px; font-weight: 500` com inversão total de cor (`background: var(--theme-foreground); color: var(--theme-background)`) em `250ms cubic-bezier(0, 0.4, 0.2, 1)`.
```

## Referências técnicas observadas
- **Site original:** `https://design.google` (`.EntityList_card__thumbnail__E6y4K`, `.Heading_title__h1`, `.Card_card_chip__label`).
