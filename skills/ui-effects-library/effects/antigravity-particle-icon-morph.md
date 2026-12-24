# Antigravity Particle-to-Icon Morphing Cards (Morfismo de Partículas em Ícones no Hover)

**Inspiração:** `https://antigravity.google` (seção *Try Solutions* — cards *For developers* e *For organizations*)  
**Tags:** `cards`, `hover`, `webgl`, `canvas`, `particulas`, `morphing`, `sdf`, `interativo`, `cta`, `google`

## Quando usar
- Seções de escolha de plano, perfil ou caminho (*"Para Desenvolvedores" vs. "Para Empresas"*, cards de feature principal, CTAs duplos de rodapé)
- Cards largos minimalistas que precisam parecer calmos em repouso, mas surpreender com uma micro-interação de altíssimo nível ao passar o mouse
- Interfaces clean (claras `#f8f9fc` / `#ffffff` ou escuras `#121317`) onde ilustrações estáticas pareceriam genéricas

## Por que funciona (regras técnicas chave)
- **Contraste repouso vs. intenção:** em repouso, as partículas ficam espalhadas organicamente em cinza neutro (`#676A72`) com leve deriva ambiente, sem competir com o título nem com o botão. No hover do card (`[data-hover-trigger]`), elas convergem suavemente para formar um símbolo geométrico nítido (ex.: chaves `{ }` de código ou cluster de cubos isométricos).
- **Amostragem de silhueta por textura/SVG offscreen:** as posições-alvo (`aTargetPos`) são extraídas lendo pixels com `alpha > 128` de um ícone PNG/SVG desenhado em um `<canvas>` offscreen (`128×128`), garantindo que qualquer ícone vetorial vire nuvem de partículas sem modelagem 3D manual.
- **Transição cromática sincronizada com `uMorph`:** conforme o fator de morfismo vai de `0 → 1` (amortecimento exponencial ou `cubic-bezier(0.165, 0.84, 0.44, 1)`), a cor interpola do neutro `#676A72` para azul cobalto `#346BF1` com acentos pontuais em coral `#FF4641`.
- **Zero bloqueio de clique:** o canvas fica em `position: absolute; inset: 0; pointer-events: none; overflow: hidden;` atrás do conteúdo tipográfico, mantendo acessibilidade, seleção de texto e foco de teclado intactos.
- **O que evitar:** não usar glow neon exagerado nem partículas grandes demais (manter escala discreta `~1.5px–3px` para preservar a nitidez da forma formada).

## Prompt pronto

```text
Crie uma seção de cards interativos (ex.: 2 cards lado a lado com cantos arredondados de 24px–36px e borda hairline `1px solid rgba(33,34,38,0.08)`) com efeito de morfismo de partículas em Canvas 2D / WebGL inspirado na seção de soluções do site antigravity.google:

- Cada card possui um `<canvas>` de fundo (`position: absolute; inset: 0; pointer-events: none`) com ~600 a 1.000 partículas nítidas (sem blur nem radial-gradient).
- Estado de repouso (sem hover): as partículas flutuam suavemente espalhadas pelo card em cinza neutro (`#676A72`, opacidade ~0.45) usando movimento senoidal/noise sutil.
- Amostragem de ícone: desenhe um ícone geométrico vetorial em um canvas offscreen (ex.: chaves `{ }` no primeiro card e um cubo isométrico no segundo) e colete coordenadas `(x, y)` dos pixels preenchidos como `targetPositions`.
- Estado ativo (hover/focus no card): interpole suavemente cada partícula da sua posição livre para sua coordenada no ícone usando amortecimento suave (`ease-out-quart` / `lerp` ~0.08 por frame), adicionando micro-repulsão sutil ao redor do cursor.
- Transição de cor no hover: ~80% das partículas migram de `#676A72` para azul cobalto (`#346BF1`) e ~20% para coral vibrante (`#FF4641`).
- Ao tirar o mouse, as partículas se desfazem organicamente de volta ao campo disperso neutro.
```

## Referências técnicas observadas
- **Site original:** `https://antigravity.google` (`section.try-solutions-section .morphing-particles-component-section`)
- **Tokens capturados no DOM:** `data-color1="#676A72"`, `data-color2="#FF4641"`, `data-color3="#346BF1"`, `data-density="50"`, `data-particles-scale="0.6"`, bordas `--shape-corner-lg: 24px` / `--shape-corner-xl: 36px`.
