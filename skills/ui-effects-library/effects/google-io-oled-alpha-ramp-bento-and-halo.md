# Google I/O OLED-Pure Bento System (Rampa Alpha 130% + Borda `::after` Sobre Mídia + Halo Cinza para Popovers)

**Inspiração:** `https://io.google` (`/2026/` e `/2026/explore` — `.keynote-card`, `.card-link_header`, `#filter-box-content`, `.stacked-hero-title`)  
**Tags:** `bento-grid`, `cards`, `oled`, `dark-mode`, `tipografia`, `box-shadow`, `popovers`, `minimalista`, `google`

## Quando usar
- Landing pages de lançamentos, conferências, SaaS premium ou dashboards em **preto puro OLED (`#000000`)**
- Sempre que cards cinzas chapados parecerem sem vida sobre `#000000`, ou quando modais/dropdowns escuros sumirem no fundo preto porque `box-shadow` preto não aparece sobre `#000000`!

## Por que funciona (regras técnicas chave)
1. **Rampa Vertical de Alpha até `130.2%` (em vez de cor sólida):**
   - Os cards do bento grid e barras de busca não usam um cinza opaco: eles aplicam `background: linear-gradient(rgba(204, 204, 204, 0.10) 0%, rgba(204, 204, 204, 0.02) 130.2%)`. Estender o ponto final para `130.2%` evita que a base do card suma totalmente, criando um volume acetinado sutil sobre `#000000`.
   - A borda `1px solid #373737` (`border-radius: 20px`) acende direto para `#ffffff` puro em `300ms cubic-bezier(0.4, 0, 0.2, 1)` no hover!
2. **Borda `::after` Pintada *Por Cima* da Mídia (`z-index: 10`):**
   - Em cards com imagem/vídeo colado no topo, navegadores costumam vazar `0.5px` da foto nos cantos arredondados. O Google I/O dá `transform: scale(1.02); transform-origin: top` na thumbnail e pinta a borda `1px solid #373737` em um `::after` absoluto por cima de tudo (`inset: 0; border-radius: inherit; z-index: 10; pointer-events: none`), garantindo cantos de `20px` cirurgicamente perfeitos.
3. **Halo Luminoso Cinza-Frio para Dropdowns e Modais sobre `#000`:**
   - Como sombra preta não existe sobre fundo `#000000`, menus flutuantes e modais usam `box-shadow: 0 4px 12px 6px rgba(165, 165, 165, 0.16)` — uma névoa fria sutil de `16%` que destaca imediatamente a janela flutuante do fundo escuro!
4. **Tipografia Pôster `120px` com `-0.04em` + `text-box-trim`:**
   - Headlines gigantes (`120px`, `font-weight: 500`, `line-height: 1.05`, `letter-spacing: -0.04em` / `-4.8px`) combinadas com `text-wrap: balance` e corte óptico de entrelinha (`text-box-trim: trim-both; text-box-edge: cap alphabetic` / `leading-trim: both`).

## Prompt pronto

```text
Construa uma interface dark-mode OLED (`#000000`) usando a arquitetura "Google I/O OLED Alpha-Ramp Bento & Luminous Halo":

- Fundo da página `#000000` puro e tipografia display estilo pôster suíço (`clamp(40px, 8.3vw, 120px)`, `font-weight: 500`, `line-height: 1.05`, `letter-spacing: -0.04em`, `text-wrap: balance`).
- Cards do Bento Grid (`border-radius: 20px`, `overflow: hidden`, `position: relative`):
  - Superfície translúcida com rampa vertical estendida: `background: linear-gradient(180deg, rgba(204, 204, 204, 0.10) 0%, rgba(204, 204, 204, 0.02) 130.2%)`.
  - Pinte a borda estrutural via `::after` por cima de qualquer imagem/mídia (`content: ""; position: absolute; inset: 0; border-radius: inherit; border: 1px solid #373737; pointer-events: none; z-index: 10; transition: border-color 300ms cubic-bezier(0.4, 0, 0.2, 1)`), mudando para `border-color: #ffffff` no hover do card.
  - Em cards com imagem de topo, aplique `transform: scale(1.02); transform-origin: top` na mídia para zero vazamento subpixel nos cantos arredondados.
- Em qualquer popover, dropdown ou modal flutuante sobre o fundo `#000000`, substitua sombras pretas invisíveis pelo halo luminoso neutro: `background: #131314; border: 1px solid #333333; box-shadow: 0 4px 12px 6px rgba(165, 165, 165, 0.16)`.
```

## Referências técnicas observadas
- **Sites originais:** `https://io.google/2026/` e `https://io.google/2026/explore`.
