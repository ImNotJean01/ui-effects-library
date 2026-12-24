# DeepMind Progressive Stepped Header Blur (Navbar com Desfoque Progressivo sem Linha Dura)

**Inspiração:** `https://deepmind.google` (`<header class="deepai-header">` na Home, `/models/gemini/` e `/models/veo/`)  
**Tags:** `navbar`, `header`, `glassmorphism`, `backdrop-filter`, `progressive-blur`, `color-mix`, `dark-mode`, `google`

## Quando usar
- Headers `sticky` / `fixed` sobre heroes imersivas (vídeos full-bleed, shaders WebGL, fotografia escura ou clara)
- Qualquer landing page premium onde o `backdrop-filter: blur(12px)` tradicional cria aquela borda reta e artificial cortando os títulos e imagens no meio quando o usuário rola a página
- Interfaces editoriais dark-first (`#121317`) ou light-first (`#ffffff`) que exigem transição invisível entre a barra de navegação e o conteúdo

## Por que funciona (regras técnicas chave)
- **Por que um único `mask-image` não basta:** no CSS, aplicar `mask-image: linear-gradient(...)` em apenas uma camada de `backdrop-filter` diminui a *opacidade* do vidro borrado, mas mantém o mesmo raio de blur até o fim (criando um halo fantasma). O DeepMind empilha **5 camadas graduadas de `backdrop-filter`** (`34px` no topo → `18px` → `10px` → `6px` → `4px` na base de `80px`), cada uma com faixas trapezoidais sobrepostas de `20%` no `mask-image`, simulando uma lente óptica real cujo raio de desfoque dissolve até `0px`.
- **Scrim atmosférico com `color-mix()`:** um pseudo-elemento `::after` estendido (`inset: -20px`, `filter: blur(12px)`) aplica um gradiente vertical usando `color-mix(in srgb, var(--surface) 100%, transparent)` descendo por `85%`, `55%`, `30%` até `transparent`, garantindo contraste perfeito de leitura nos links do menu sem fechar uma caixa sólida.
- **Transparência total no topo (`scrollY = 0`):** enquanto a página está no topo sobre uma hero full-bleed, as camadas têm `opacity: 0` (apenas os botões em pílula flutuam); ao rolar, o desfoque progressivo acende suavemente (`0.25s cubic-bezier(0.16, 1, 0.3, 1)`).
- **O que evitar:** não colocar `border-bottom` na navbar com progressive blur — uma linha horizontal estraga completamente a ilusão de dissolução óptica.

## Prompt pronto

```text
Crie um header sticky de 80px de altura com "Progressive Stepped Optical Blur" inspirado no header global do site deepmind.google (sem borda inferior dura):

- No topo da página (`scrollY < 10`), mantenha as camadas de blur com `opacity: 0` para que o header flutue totalmente transparente sobre a Hero; ao rolar, faça fade-in suave (`transition: opacity 0.25s cubic-bezier(0.16, 1, 0.3, 1)`).
- Dentro de um container absoluto (`inset: 0; height: 80px; z-index: -1; pointer-events: none`), empilhe 5 spans absolutos de desfoque progressivo com faixas de `mask-image` sobrepostas para eliminar costuras visíveis:
  1. `backdrop-filter: blur(34px)` + `mask-image: linear-gradient(to bottom, #000 0%, transparent 22%)`
  2. `backdrop-filter: blur(18px)` + `mask-image: linear-gradient(to bottom, #000 0%, #000 20%, transparent 42%)`
  3. `backdrop-filter: blur(10px)` + `mask-image: linear-gradient(to bottom, transparent 0%, #000 20%, #000 40%, transparent 62%)`
  4. `backdrop-filter: blur(6px)`  + `mask-image: linear-gradient(to bottom, transparent 20%, #000 40%, #000 60%, transparent 82%)`
  5. `backdrop-filter: blur(4px)`  + `mask-image: linear-gradient(to bottom, transparent 40%, #000 60%, #000 80%, transparent 100%)`
  (inclua `-webkit-backdrop-filter` e `-webkit-mask-image` para Safari).
- Adicione uma camada atmosférica (`::after` com `pointer-events: none`) usando `linear-gradient(to bottom, color-mix(in srgb, var(--surface, #121317) 95%, transparent) 0%, color-mix(in srgb, var(--surface, #121317) 55%, transparent) 45%, transparent 100%)` para garantir contraste impecável da tipografia.
```

## Referências técnicas observadas
- **Site original:** `https://deepmind.google` (`.header-bar__blur` e `.header-bar__blur-layer--1` a `--5` em `site.css`)
- **Superfície base dark DeepMind:** `--surface: #121317`, texto primário `#f8f9fc`, texto secundário `#b2bbc5`.
