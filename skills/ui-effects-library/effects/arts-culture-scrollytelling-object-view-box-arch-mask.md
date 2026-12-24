# Arts & Culture Guided Deep-Zoom Scrollytelling & Arch Mask (Pan-and-Zoom com `object-view-box` + Máscara em Arco `cqw`)

**Inspiração:** `https://artsandculture.google.com` (`/story/...` exposições imersivas + revelação de cards em arco)  
**Tags:** `scrollytelling`, `zoom`, `object-view-box`, `container-queries`, `clip-path`, `editorial`, `museu`, `sticky`, `google`

## Quando usar
- Histórias visuais (*scrollytelling*), estudos de caso detalhados (ex.: mostrar detalhes de uma UI, arquitetura, fotografia ou ilustração guiando o olhar do leitor a cada capítulo rolado)
- Cards ou slides editoriais que precisam de uma revelação geométrica elegante em formato de **janela em arco** sem deformar o semicírculo quando o card muda de proporção

## Por que funciona (regras técnicas chave)
1. **Palco Sticky `100dvh` + Pan-and-Zoom Nativo com CSS `object-view-box`:**
   - A imagem de alta resolução fica presa no fundo (`position: sticky; top: 0; height: 100dvh`), enquanto os blocos de narrativa sobem espaçados por `margin-bottom: calc(100vh - 56px)` sobre um scrim suave.
   - Em vez de contas frágeis de `transform-origin` + `scale` em wrappers aninhados, o recorte focal usa `object-view-box: inset(var(--crop-top) var(--crop-right) var(--crop-bottom) var(--crop-left))` com `transition: object-view-box 800ms cubic-bezier(0.645, 0.045, 0.355, 1)` (com fallback em `transform: scale() translate()`), guiando a câmera suavemente de um detalhe da obra para outro a cada capítulo!
   - No rodapé do palco, uma barra segmentada por capítulos preenche `width: var(--step-progress)` (`0% → 100%`) em tempo real conforme o scroll daquele capítulo.
2. **Máscara de Janela em Arco Responsiva via Container Queries (`cqw` / `cqh`):**
   - Usar `%` em `border-radius` ou `clip-path: inset(... round 50%)` cria uma elipse achatada se o card for retangular.
   - O Arts & Culture define `container-type: size` no card e usa unidades `50cqw` no `clip-path: inset(0 0 0 0 round 50cqw 50cqw 0 0)` (trocando automaticamente para arco horizontal com `@container (width > 100cqh)`), garantindo um **arco circular matematicamente perfeito** em qualquer tamanho de card!

## Prompt pronto

```text
Implemente uma seção de narrativa visual "Guided Deep-Zoom Scrollytelling & Container-Query Arch Reveal" inspirada nas exposições do site artsandculture.google.com:

1. Palco Scrollytelling Guiado:
   - Crie um palco `position: sticky; top: 0; height: 100dvh; overflow: hidden` exibindo uma imagem/cena em alta resolução, sobreposto por 3 a 5 cartões de capítulo que rolam verticalmente (`margin-bottom: 90vh`) com fundo translúcido escuro (`backdrop-filter: blur(10px); background: rgba(0,0,0,0.55); border-radius: 20px`).
   - A cada capítulo ativo (`IntersectionObserver` + progresso de scroll), anime suavemente o foco da câmera para uma região específica `(top, right, bottom, left)` da imagem em `800ms cubic-bezier(0.645, 0.045, 0.355, 1)` usando `object-view-box: inset(...)` (com fallback `transform: translate3d(...) scale(...)` para suporte universal).
   - Exiba na base do palco uma barra de progresso segmentada por capítulos (`flex: 1; height: 3px; background: rgba(255,255,255,0.2)`) onde o segmento ativo preenche `width: var(--step-progress)` conforme a rolagem.
2. Revelação em Janela de Arco Geométrico (`cqw`):
   - Em cards de abertura/galeria, aplique `container-type: size` e revele a imagem animando `clip-path` de `inset(100% 0 0 0 round 50cqw 50cqw 0 0)` até `inset(0 0 0 0 round 50cqw 50cqw 0 0)` em `750ms cubic-bezier(0.645, 0.045, 0.355, 1)` combinado com leve drift Ken Burns (`scale(1 -> 1.08)` em `5s`).
```

## Referências técnicas observadas
- **Site original:** `https://artsandculture.google.com/story/HgVxEd1gFTUBjA` (`.ImTtue`, `.FUreEb`, `@keyframes arch-window-mask`, `.VGWlQ` `object-view-box`).
