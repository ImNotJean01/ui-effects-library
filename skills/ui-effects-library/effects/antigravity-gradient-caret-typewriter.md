# Antigravity Gradient Caret Typewriter (Digitação Multi-linha com Cursor Espectral sem Layout Thrashing)

**Inspiração:** `https://antigravity.google` (componente `TypedHeader` na Hero `h1`, manifesto *Agent-First* e card de Download)  
**Tags:** `tipografia`, `hero`, `typewriter`, `cursor`, `animacao`, `scroll-reveal`, `performance`, `google`

## Quando usar
- Headlines principais (`h1` / `h2`) de produtos de IA, ferramentas dev, agentes autônomos ou portfólios tech
- Frases-manifesto que entram conforme o usuário rola a página (`IntersectionObserver`), dando sensação de inteligência viva escrevendo na tela
- Títulos grandes com quebra automática em múltiplas linhas onde cursores CSS comuns (`border-right`) quebram ou ficam presos na largura do container

## Por que funciona (regras técnicas chave)
- **Zero Layout Thrashing (coordenadas pré-cacheadas):** em vez de inserir/remover caracteres no DOM (o que faz as palavras pularem de linha no meio da digitação!), o texto inteiro já existe renderizado no layout final dividido em `<span class="word"><span class="char" style="opacity: 0">...</span></span>`. As coordenadas `(x, y)` de cada caractere são medidas **uma única vez** (`offsetLeft + offsetWidth`, `offsetTop`) antes da animação e recalculadas apenas em `ResizeObserver`.
- **Cursor físico independente com `translate3d`:** o cursor vertical colorido (`height: 1em`, largura `3px–4px`, gradiente vertical azul/ciano/coral) se move exclusivamente na GPU via `transform: translate3d(var(--cursor-pos-x), var(--cursor-pos-y), 0)`, saltando com precisão cirúrgica inclusive nas quebras de linha.
- **Piscar seco de terminal moderno:** keyframe curto de `0.5s` (`0% { opacity: 0 } 10% { opacity: 1 } 100% { opacity: 0 }`) que permanece piscando ao final da última palavra (`data-cursor-persists="true"`) ou some suavemente após concluir (`false`).
- **Acessibilidade preservada:** o texto fatiado recebe `aria-hidden="true"` enquanto um `sr-only` (ou `aria-label` no container) entrega a frase limpa para leitores de tela.
- **O que evitar:** nunca animar `innerHTML` / `textContent` letra por letra em títulos multi-linha (causa reflow constante e faz palavras longas começarem numa linha e pularem para a de baixo).

## Prompt pronto

```text
Implemente um componente de headline animada "Gradient Caret Typewriter" inspirado no TypedHeader do site antigravity.google:

- Renderize o texto final já diagramado no fluxo normal, envolvendo palavras e caracteres em spans (`opacity: 0` inicial nos caracteres) para que as quebras de linha nunca mudem durante a digitação. Inclua texto acessível para leitores de tela.
- Antes de iniciar a animação (e em um ResizeObserver passivo), faça cache das coordenadas `(endX, y)` de cada caractere relativas ao container (`position: relative`).
- Posicione um cursor vertical absoluto (`width: 3.5px; height: 0.95em; border-radius: 999px; pointer-events: none`) estilizado com gradiente vertical vibrante (`linear-gradient(180deg, #346BF1 0%, #8AB4F8 52%, #FF4641 100%)`).
- Quando o título entrar na viewport (IntersectionObserver), revele os caracteres sequencialmente (~22ms–32ms por caractere, com micro-pausa natural de ~90ms em pontuações) mudando apenas `opacity: 0 -> 1` e atualizando `transform: translate3d(x, y, 0)` do cursor via CSS variables.
- Ao terminar de digitar, mantenha o cursor posicionado após o último caractere piscando com `@keyframes blink` de `0.5s` (ou permita prop `persistCursor={false}` para fazer fade-out após 600ms).
```

## Referências técnicas observadas
- **Site original:** `https://antigravity.google` (`[data-typed-header]`, `.cursor-container`, `.blinking-cursor`)
- **Tipografia usada junto ao efeito:** `Google Sans Flex` (`107px` na Hero desktop / `54px` em `heading-3`, `font-weight: 450`, `letter-spacing: -0.02em`).
