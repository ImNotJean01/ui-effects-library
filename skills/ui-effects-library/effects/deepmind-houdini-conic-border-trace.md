# DeepMind CSS Houdini Conic Border Trace (Traçado Luminoso de Borda 360° + Tabs Deslizantes)

**Inspiração:** `https://deepmind.google` (`.card-expand` / `trace-border-in` + `.tabs__container` em `/models/gemini/`)  
**Tags:** `cards`, `borda`, `css-houdini`, `conic-gradient`, `hover`, `tabs`, `micro-interacao`, `dark-mode`, `google`

## Quando usar
- Cards expansíveis, cards de destaque de planos/modelos de IA, bento grids em dark mode (`#121317` / `#18191d`) ou inputs de prompt em foco
- Seções com abas de largura variável (ex.: comparativo de modelos, episódios de podcast, categorias de features) onde a linha ativa precisa deslizar fisicamente de uma aba para outra
- Quando você quer um efeito de "feixe desenhando a borda arredondada" em **CSS puro a 60fps**, sem gambiarras de SVG `stroke-dasharray` que deformam quando o card muda de tamanho

## Por que funciona (regras técnicas chave)
- **Animação real de ângulo com `@property` (CSS Houdini):** navegadores não animam `conic-gradient` nativamente, mas ao registrar `@property --border-angle { syntax: "<angle>"; initial-value: 0deg; inherits: false; }`, o CSS consegue interpolar `--border-angle` de `0deg` até `360deg` suavemente.
- **Recorte cirúrgico do miolo (`mask-composite: exclude`):** o pseudo-elemento `::after` usa `padding: 1.5px` (a espessura exata da borda) combinado com duas máscaras (`content-box` e `border-box`) em `mask-composite: exclude` (`-webkit-mask-composite: destination-out`). Isso vaza o centro do card respeitando qualquer `border-radius` (`16px`, `24px`, `36px`) mesmo que o card seja fluido ou responsivo!
- **Paleta fria de alta precisão:** transição ciano-elétrico (`#12b5cb`) para azul Google (`#1a73e8`) em `0.3s`–`0.55s ease-in-out`, muito mais elegante que arco-íris RGB gamer.
- **Par perfeito — Sublinhado Deslizante por Variáveis CSS (`.tabs__container::after`):** um único `::after` de `1px` de altura lê `left: var(--selected-border-left)` e `width: var(--selected-border-width)` com `transition: left 0.2s ease, width 0.2s ease`, adaptando-se a labels de qualquer tamanho.

## Prompt pronto

```text
Implemente cards dark-mode (`#18191d` sobre fundo `#121317`, `border-radius: 24px`, borda base `1px solid rgba(230, 234, 240, 0.08)`) com o efeito "CSS Houdini Conic Border Trace" inspirado no site deepmind.google:

- Registre a custom property tipada `@property --border-angle { syntax: "<angle>"; initial-value: 0deg; inherits: false; }`.
- No pseudo-elemento `::after` do card (`position: absolute; inset: 0; border-radius: inherit; padding: 1.5px; pointer-events: none`), recorte o interior usando:
  `-webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0) border-box;`
  `-webkit-mask-composite: destination-out; mask-composite: exclude;`
- Ao passar o mouse ou focar/ativar o card, dispare uma animação `trace-border-in` (`0.45s cubic-bezier(0.16, 1, 0.3, 1) forwards`) que anima `--border-angle` de `0deg` a `360deg` dentro de:
  `background: conic-gradient(from 0deg, #12b5cb 0deg, #1a73e8 calc(var(--border-angle) + 1deg), transparent var(--border-angle), transparent 360deg);`
- Se a seção tiver abas de filtro acima dos cards, use um único indicador `::after` (`height: 1.5px; background: #f8f9fc`) posicionado por `--selected-border-left` e `--selected-border-width` medidos via `offsetLeft` e `offsetWidth` da aba ativa.
```

## Referências técnicas observadas
- **Site original:** `https://deepmind.google` e `https://deepmind.google/models/gemini/` (`.card-expand.gradient-active::after`, `@keyframes trace-border-in`, `.tabs__container::after`).
