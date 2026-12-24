# Antigravity Sine-Wave Floating Marquee & Scroll Scale (Faixa de Medalhões em Gravidade Zero)

**Inspiração:** `https://antigravity.google` (`section.agent-first-section` + `#download-section` + `.video-wrapper`)  
**Tags:** `marquee`, `scroll`, `animacao`, `sine-wave`, `cursor-magnetico`, `scroll-timeline`, `medalhoes`, `google`

## Quando usar
- Faixas de integrações, skills, ferramentas, ícones de stack ou logos de parceiros — substituindo aquele marquee horizontal reto e batido que todo template SaaS usa
- Transição entre a Hero e a seção de proposta de valor / manifesto
- Combina perfeitamente com cards de vídeo/CTA que crescem suavemente conforme entram no scroll (`scale(0.88 -> 1)`) e cursor em pílula magnética

## Por que funciona (regras técnicas chave)
- **Movimento em dois eixos (Horizontal + Onda Senoidal Faseada):** enquanto a trilha inteira desliza horizontalmente em velocidade constante, cada medalhão circular (`98px × 98px` no desktop, `70px` no mobile) oscila verticalmente em sua própria fase senoidal (`y = Math.sin(t * 2.1 + index * 0.65) * 35px`). O olho percebe imediatamente uma fita orgânica flutuando em gravidade zero.
- **Medalhões translúcidos com borda hairline:** fundo `#b7bfd917` (`rgba(183, 191, 217, 0.09)`), `border: 1px solid rgba(33, 34, 38, 0.06)`, `border-radius: 50%`, `backface-visibility: hidden` e `will-change: transform`.
- **`overflow-x: clip` em vez de `hidden`:** corta o vazamento horizontal da fita sem criar novo container de scroll nem quebrar `position: sticky` em seções vizinhas, dando espaço vertical livre para a amplitude de `±35px` da onda.
- **Bônus complementar do mesmo fluxo no site:**
  1. **CSS Scroll-Driven Scale (`animation-timeline: view()`):** cards grandes de destaque/download entram de `scale(0.88)` até `scale(1)` entre `entry 15%` e `cover 45%` usando CSS nativo a 60fps.
  2. **Cursor Pílula Magnético em Vídeos:** sobre áreas de mídia (`cursor: none`), o botão estático central encolhe (`scale(0.8)`, `opacity: 0`) e uma pílula branca `999px` (`Play intro`) segue o ponteiro via `translate3d`.

## Prompt pronto

```text
Crie uma faixa de ícones/integrações em "gravidade zero" (Dual-Axis Sine-Wave Floating Marquee) inspirada na Agent-First Section do site antigravity.google:

- Container com `overflow-x: clip` e padding vertical suficiente (pelo menos 64px acima e abaixo) para acomodar a ondulação vertical sem cortar os círculos.
- Lista flexível sem quebra (`display: flex; flex-wrap: nowrap; gap: 10px; will-change: transform`) duplicada para loop infinito perfeito.
- Cada item é um medalhão circular (`width: 96px; aspect-ratio: 1; border-radius: 50%`, reduzindo para `70px` no mobile) com superfície sutil `rgba(183, 191, 217, 0.09)` e borda hairline `1px solid rgba(33, 34, 38, 0.07)` (ou `rgba(255,255,255,0.08)` no dark mode), centralizando um ícone minimalista de `34px`.
- Em um único loop `requestAnimationFrame` (respeitando `prefers-reduced-motion`):
  1. Desloque a trilha horizontalmente em loop contínuo (`translate3d(-xOffset, 0, 0)` a ~38px/s).
  2. Aplique em cada medalhão um deslocamento vertical senoidal defasado pelo índice: `y = Math.sin(elapsed * 2.1 + index * 0.65) * 34`, via `translate3d(0, ${y}px, 0)`.
- No hover de um medalhão individual, adicione leve destaque de superfície e transição suave `cubic-bezier(0.165, 0.84, 0.44, 1)`.
```

## Referências técnicas observadas
- **Site original:** `https://antigravity.google` (`ul.icon-list[data-bouncer-list] > li[data-bouncer] > .bouncer`)
- **Easings do sistema Antigravity:** `--ease-out-quart: cubic-bezier(.165, .84, .44, 1)`, `--ease-out-expo: cubic-bezier(.19, 1, .22, 1)`, `--ease-out-back: cubic-bezier(.34, 1.85, .64, 1)`.
