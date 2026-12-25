# Biometric Heartbeat Hold-to-Unseal Card (Desbloqueio Tátil por Pulso & Íris Radial)

**Inspiração:** Interações biométricas iOS / Apple Watch Digital Touch + convites secretos mobile-first  
**Tags:** `cards`, `micro-interação`, `mobile-first`, `press-and-hold`, `clip-path`, `svg-ring`, `haptics`, `pointer-events`, `reveal`, `autoral`

**Resumo:** Card confidencial selado que exige **pressionar e segurar o dedo ou mouse por ~1.5s** (`PointerEvents` unificados) para romper o lacre: enquanto o usuário segura, ondas concêntricas de batimento cardíaco pulsam a partir do medalhão central, um anel vetorial carmesim-champanhe preenche via `stroke-dashoffset` a 60fps com feedback háptico (`navigator.vibrate`), e ao completar 100% o conteúdo oculto desabrocha exatamente a partir da coordenada `(x, y)` do toque usando `clip-path: circle(0% -> 155% at var(--unseal-x) var(--unseal-y))`.

---

## Quando usar

- Vales secretos, *easter eggs*, spoilers, cartas pessoais, cupons exclusivos ou cards de "recompensa desbloqueável" em landing pages criativas e experiências mobile-first.
- Quando um clique simples parece banal demais e você quer criar **tensão física real** (compromisso de 1.5s segurando o polegar na tela) antes da revelação.

---

## Por que funciona (regras técnicas chave)

1. **Origem espacial exata do toque (`--unseal-x`, `--unseal-y`):** No `pointerdown`, mede-se `((clientX - rect.left) / rect.width) * 100%` e salva-se em CSS Custom Properties. Quando o tempo completa, a camada revelada expande via `clip-path: circle(155% at var(--unseal-x) var(--unseal-y))` com `cubic-bezier(0.19, 1, 0.22, 1)`, nascendo literalmente debaixo do dedo do usuário.
2. **Feedback de cancelamento com personalidade (*Short-Hold Tease*):** Se a pessoa soltar antes de `1.45s` (`pointerup` / `pointerleave`), o anel `stroke-dashoffset` zera instantaneamente, o card aplica um micro-shake horizontal (`±5px` em `380ms`) e troca a legenda provocando quem desistiu no meio.
3. **Zero conflito com scroll e seleção de texto no celular:** Usa `user-select: none; -webkit-user-select: none; touch-action: manipulation` no card selado, evitando menu de contexto de texto no iOS/Android durante o *long-press* sem travar a rolagem vertical da página.
4. **Acessível:** Respeita `prefers-reduced-motion: reduce` permitindo desbloqueio imediato sem exigir animações de pulso contínuas.

---

## Prompt pronto

```text
Implemente um componente interativo "Biometric Heartbeat Hold-to-Unseal Card" compatível com mouse e touch (PointerEvents):

1. Anatomia em duas camadas dentro de um card escuro (`#13131A`, `border-radius: 22px`, `overflow: hidden`, `position: relative`, `user-select: none`, `touch-action: manipulation`):
   - Camada interna `.secret-revealed-content` já diagramada, mas recortada inicialmente por `clip-path: circle(0% at var(--unseal-x, 50%) var(--unseal-y, 50%))` com `transition: clip-path 850ms cubic-bezier(0.19, 1, 0.22, 1)`.
   - Camada frontal `.secret-seal-veil` (`position: absolute; inset: 0; z-index: 3`) exibindo um anel SVG circular (`r="36"`, circunferência `226.2`, gradiente `#FF2A33 -> #E6C28B`), duas bordas concêntricas `.seal-pulse` para ondas de batimento cardíaco e uma instrução curta ("Segure por 1.5s para romper o lacre").
2. Mecânica Press-and-Hold a 60fps:
   - No `pointerdown`, calcule a posição percentual `(x%, y%)` relativa ao card e grave em `--unseal-x` e `--unseal-y`; adicione `.is-holding` (leve compressão `scale(0.985)` + animação dupla `heartbeatRipple` de `0.72s` com delay de `0.22s`), dispare `navigator.vibrate?.(15)` e interpola `stroke-dashoffset` de `226.2` até `0` ao longo de `1450ms` via `requestAnimationFrame`.
   - Se `pointerup` / `pointerleave` ocorrer antes de `100%`, cancele o `requestAnimationFrame`, resete `stroke-dashoffset`, aplique um shake horizontal suave (`±5px`) e mostre uma mensagem provocativa de tentativa incompleta.
   - Ao atingir `100%`, adicione `.is-unsealed` (expandindo o `clip-path` para `155%` a partir do ponto tocado e dissolvendo `.secret-seal-veil` com `opacity: 0; transform: scale(1.08)`), disparando `navigator.vibrate?.([25, 35, 55])`.
```

---

## Referências / Implementação Original

- Criado originalmente para a landing page autoral **`24.12 • Para Mommy`** (`scratch/natal-para-ela/effects.js` → `mountHoldToUnseal`).
