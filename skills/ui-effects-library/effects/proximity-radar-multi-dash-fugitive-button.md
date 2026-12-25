# Proximity-Radar & Multi-Dash Zig-Zag Fugitive Button (Botão Fugitivo com Radar Antecipado + Sprint Lateral Triplo)

**Inspiração:** CTAs provocativos / convites interativos onde a opção "recusar" se recusa fisicamente a ser clicada  
**Tags:** `cta`, `botao`, `micro-interacao`, `playful`, `pointer-events`, `mobile-first`, `repulsao`, `zig-zag`, `gpu-translate3d`, `autoral`

**Resumo:** Botão secundário impossível de capturar no desktop e no celular: no mouse, um **radar magnético de proximidade** (`Math.hypot` dentro da arena) detecta o cursor ~90px **antes** de encostar na borda e dispara uma fuga direcional de `95ms` com inclinação cinética (`rotate(±5deg)`); no toque ou tentativa de clique direto (`pointerdown` / `touchstart`), executa um **sprint triplo em zigue-zague** (`0ms → 92ms → 188ms`) correndo de um lado para o outro dentro dos limites seguros da viewport sem nunca gerar overflow horizontal.

---

## Quando usar

- Seções finais de convites criativos, pedidos especiais, quizzes, *easter eggs* ou landing pages bem-humoradas onde existem duas escolhas, mas uma delas é uma provocação que foge do usuário.
- Quando implementações ingênuas de "botão que foge no `:hover`" falham por serem lentas demais (`>250ms`, permitindo clicar no meio da animação), vazarem para fora da tela do celular ou não reagirem no touch.

---

## Por que funciona (regras técnicas chave)

1. **Radar antecipado no container pai (`pointermove` em vez de só `mouseenter`):** Esperar `mouseenter` permite que cliques rápidos acertem o botão antes do navegador recalcular a posição. Medir `Math.hypot(clientX - btnCenterX, clientY - btnCenterY) < triggerRadius` no container pai faz o botão saltar para o hemisfério oposto **antes** do cursor tocá-lo.
2. **Transição balística de `95ms` (`cubic-bezier(0.12, 0.98, 0.24, 1)`):** Arrancada quase instantânea na GPU (`translate3d` + leve `rotate` proporcional à direção horizontal), impossibilitando *double-click sniping*.
3. **Combo *Panic Zig-Zag Sprint* no Touch / Clique (`correndo de um lado pro outro`):** Em telas touch não existe cursor pairando antes do toque. Ao interceptar `pointerdown` e `touchstart` (`{ passive: false }` + `preventDefault()`), o botão dispara uma sequência coreografada de 3 saltos (`+94% maxX` → `-92% maxX` em `92ms` → posição final aleatória em `188ms`), dando a sensação viva de que ele levou um susto e saiu correndo de um lado para o outro!
4. **Caixa de contenção responsiva (`maxX` calculado ao vivo):** `maxX = (safeContainerWidth - btnRect.width) * 0.5` garante que mesmo quando o texto interno do botão cresce (trocando frases provocativas a cada esquiva), ele nunca corta na lateral de um celular de `360px`.

---

## Prompt pronto

```text
Implemente um "Proximity-Radar & Multi-Dash Zig-Zag Fugitive Button" impossível de clicar tanto no mouse quanto no celular (sem vazamento horizontal):

1. CSS de Resposta Ultra-Rápida (GPU):
   - Coloque o botão dentro de uma `.dodge-zone` (`min-height: 118px; width: 100%; display: flex; align-items: center; justify-content: center`) contida na seção `.climax-arena` (`overflow: hidden`).
   - No botão fugitivo, aplique `touch-action: none; user-select: none; will-change: transform; transition: transform 95ms cubic-bezier(0.12, 0.98, 0.24, 1)`.
2. Radar Magnético no Desktop (`pointermove` na arena):
   - Quando `e.pointerType === "mouse"`, calcule a distância euclidiana do ponteiro até o centro atual do botão (`getBoundingClientRect()`).
   - Se `dist < Math.max(88, rect.width * 0.58)` (com throttle de `55ms`), salte imediatamente para o hemisfério horizontal oposto dentro de `maxX = (safeWidth - btnWidth) * 0.5` e `±46px` em Y, adicionando inclinação cinética `rotate(±4deg)` e avançando para o próximo texto provocativo do array.
3. Sprint Triplo em Zigue-Zague no Touch / Clique (`pointerdown` + `touchstart` com `passive: false` e `preventDefault()`):
   - Ao tentar tocar ou clicar em cima, bloqueie a ação padrão, limpe timers anteriores e execute 3 saltos encadeados: `0ms` para um extremo lateral (`±0.94 * maxX`), `92ms` correndo para o extremo oposto (`∓0.92 * maxX`) com inclinação invertida, e `188ms` estabilizando em uma coordenada segura com `rotate(0deg)`.
   - Bloqueie foco via teclado (`focus` -> `blur()` + sprint) quando o objetivo for 100% lúdico.
```

---

## Referências / Implementação Original

- Criado e refinado a pedido do Jean na landing page **`24.12 • Para Alguém Especial`** (`scratch/natal-para-ela/effects.js` → `initClimaxAndModal`).
