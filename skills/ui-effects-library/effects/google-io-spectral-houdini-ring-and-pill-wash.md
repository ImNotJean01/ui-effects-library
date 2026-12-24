# Google I/O Spectral Iridescent Conic Ring & Hover Pill Wash (Anel Espectral Giratório + Pílula Iridescente)

**Inspiração:** `https://io.google` (`/2026/` — `.reg-pill-gradient`, `.live-now-gradient`, `.keynote-card-live`)  
**Tags:** `botoes`, `badges`, `borda`, `css-houdini`, `conic-gradient`, `iridescente`, `espectral`, `oled`, `dark-mode`, `google`

## Quando usar
- Botões CTA principais em hero sections escuras (`#000000`), badges "AO VIVO / NOVO", pílulas de inscrição ou cards em destaque de eventos/lançamentos de IA
- Quando você quer um acabamento cromático multicolorido **extremamente fino (`1px`–`2px`) e elegante**, sem parecer neon exagerado nem vazar blur para fora do botão

## Por que funciona (regras técnicas chave)
- **Ângulos cromáticos calibrados a dedo (não distribuídos igualmente):** em vez de dividir as cores de `60° em 60°` (o que cria aquele arco-íris infantil de roda de cores), o Google I/O concentra os stops assimetricamente ao redor do anel (`142.8°` azul `#4285f4` → `175.7°` magenta `#bb55a1` → `194.2°` vermelho `#ea4335` → `246.9°` amarelo `#fbbc04` → `268.6°` lima `#b9d84c` → `305.1°–330.3°` esmeralda `#38a852` → `353.7°` azul `#4285f4`), deixando quase metade do arco respirar em azul profundo!
- **Duas variações complementares com `@property --live-border-angle` + `mask-composite: exclude`:**
  1. **Card/Badge Giratório:** anima `--live-border-angle` de `270deg` para `630deg` (`3s linear`), vazando o interior transparente perfeitamente com `padding: 1.5px` e `-webkit-mask-composite: xor; mask-composite: exclude`.
  2. **Pílula CTA com Crossfade + Banho Interno de `10%` Alpha no Hover (`.reg-pill-gradient`):** em repouso, é uma pílula minimalista preta com `border: 1px solid #ffffff`. No `:hover`, a borda branca zera (`transparent`), o anel cônico `::before` acende (`opacity: 0 -> 1` em `200ms`), e o fundo interno do botão recebe **o mesmo gradiente cônico com `10%` de opacidade (`rgba(..., 0.10)`)** — criando um reflexo interno de vidro colorido super sofisticado!

## Prompt pronto

```text
Crie botões CTA em pílula e badges/cards destacados com o efeito "Google I/O Calibrated Spectral Conic Ring & 10% Hover Wash" sobre fundo OLED `#000000`:

- Registre `@property --spectral-angle { syntax: "<angle>"; inherits: false; initial-value: 270deg; }`.
- Use os stops cromáticos assimétricos calibrados do Google I/O:
  `conic-gradient(from var(--spectral-angle) at 50% 50.12%, #4285f4 143deg, #bb55a1 176deg, #ea4335 194deg, #fbbc04 247deg, #b9d84c 269deg, #38a852 305deg 330deg, #4285f4 354deg)`
- Para a borda nítida de `1px`–`2px` em `::before` (`position: absolute; inset: 0; border-radius: inherit; padding: 1.5px; pointer-events: none`), recorte o interior usando:
  `-webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0); -webkit-mask-composite: xor; mask-composite: exclude;`
- Variante Botão Pílula Hover:
  - Em repouso: `background: transparent; color: #fff; border: 1px solid #fff` com `::before { opacity: 0; transition: opacity 200ms ease }`.
  - No `:hover`: `border-color: transparent`, `::before { opacity: 1 }` e aplique no `background` do botão uma versão com `10%` de opacidade dos mesmos stops espectrais.
- Variante Card/Badge Ao Vivo: mantenha `::before` visível e gire `--spectral-angle` de `270deg` a `630deg` (`3s linear`, pausando em `prefers-reduced-motion: reduce`).
```

## Referências técnicas observadas
- **Site original:** `https://io.google/2026/` (`/2026/assets/css/global.css` — `.reg-pill-gradient`, `.live-now-gradient`, `.keynote-card-live`).
