# Google Labs Liquid SVG Pill + Fibonacci Slot-Flip (Botão Pílula com Tensão Superficial e Flip Áureo)

**Inspiração:** `https://labs.google` (pílulas de categoria e CTAs do pré-footer `.pre-footer__cta.is-liquid`)  
**Tags:** `botao`, `cta`, `hover`, `svg`, `bezier`, `liquid`, `tipografia`, `fibonacci`, `micro-interacao`, `google`

## Quando usar
- Botões primários de CTA, pílulas de filtro de categorias ou links de destaque no hero e pré-footer
- Projetos criativos, portfólios de design engineer ou landing pages que precisam de uma sensação **tátil e física** ao passar o mouse (muito acima de um `scale(1.03)` comum)

## Por que funciona (regras técnicas chave)
- **Tensão superficial via SVG Bezier (em vez de `border-radius` estático):** o fundo da pílula é um `<svg>` absoluto medido via `ResizeObserver` que desenha uma cápsula de 8 pontos Bezier cúbicos (`r = H / 2`). No hover/ativo (`data-liquid-hover="true"`), os pontos de controle inflam sutilmente para fora (`--liquid-bulge-ratio: ~1.05%` da largura `W` nas faces horizontais e `±1.2px` nas pontas), interpolados por mola em `requestAnimationFrame` — como uma gota sob tensão superficial.
- **Matemática Fibonacci + Proporção Áurea no texto:** dentro do botão, duas cópias idênticas do texto divididas em spans por caractere (`--i: 0, 1, 2...`) ocupam a mesma célula CSS Grid (`grid-template-areas: "stack"; overflow: hidden`). Os tempos e distâncias usam números da sequência de Fibonacci e `φ` (`--phi: 1.618`):
  - Deslocamento vertical de saída/entrada: `±1.618em` (`calc(1em * var(--phi))`)
  - Duração do `transform`: **`377ms`** `cubic-bezier(0.4, 0, 0.2, 1)`
  - Duração da `opacity`: **`233ms`** `cubic-bezier(0.4, 0, 0.2, 1)`
  - Stagger em onda por caractere: **`8ms`** (`calc(var(--i) * 8ms)`)
- **O que evitar:** não exagerar na deformação do SVG (acima de `3%` parece borracha cartunesca; `~1%–1.5%` dá o refinamento sutil do Google Labs).

## Prompt pronto

```text
Crie um componente de botão pílula interativo "Liquid SVG Pill + Fibonacci Character Flip" inspirado nos CTAs do site labs.google:

1. Camada de fundo líquida (SVG):
   - Meça `(W, H)` do botão via `ResizeObserver` e desenhe um `<svg class="absolute inset-0 -z-10 overflow-visible">` com um `<path>` formando uma cápsula Bezier perfeita (`r = H / 2`).
   - No hover/focus, anime via `requestAnimationFrame` (mola suave / lerp) um abaulamento sutil de tensão superficial nos pontos de controle Bezier: infle os arcos superior e inferior em `~0.012 * W` pixels e as extremidades laterais em `~1.3px`, voltando suavemente à cápsula reta ao sair.
2. Camada tipográfica com Flip Áureo (Fibonacci):
   - Empilhe duas linhas do label (`default` e `hover`, a segunda com `aria-hidden="true"`) na mesma célula (`display: inline-grid; grid-template-areas: "stack"; overflow: hidden`).
   - Envolva cada caractere em `<span style="--i: index">` (preservando espaços com `\u00A0`).
   - Configure `--phi: 1.618`, `transition: transform 377ms cubic-bezier(0.4, 0, 0.2, 1), opacity 233ms cubic-bezier(0.4, 0, 0.2, 1)` e `transition-delay: calc(var(--i) * 8ms)`.
   - Em repouso: texto default em `translateY(0)` (`opacity: 1`) e texto hover em `translateY(calc(1em * 1.618))` (`opacity: 0`).
   - No hover: texto default sobe para `translateY(calc(-1em * 1.618))` (`opacity: 0`) enquanto o texto hover desliza para `translateY(0)` (`opacity: 1`) em onda rápida da esquerda para a direita.
```

## Referências técnicas observadas
- **Site original:** `https://labs.google` (`a.pre-footer__cta.is-liquid`, `svg.liquid-button__svg`, `.pre-footer__cta-char`).
