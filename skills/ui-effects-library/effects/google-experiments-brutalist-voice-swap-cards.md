# Experiments with Google Brutalist Voice-Swap Cards (Troca Vertical de Voz Tipográfica Sans → Mono + Azul Cobalto `#1b30fc`)

**Inspiração:** `https://experiments.withgoogle.com` (`.homebox-container .box-holder` e `.expt-box .action-overlay`)  
**Tags:** `cards`, `hover`, `tipografia`, `brutalista`, `galeria`, `monospace`, `video-hover`, `zero-radius`, `google`

## Quando usar
- Galerias de portfólio, laboratórios criativos, diretórios de projetos, showcases de código/arte ou vitrines com espírito de museu contemporâneo
- Quando todo mundo está usando `border-radius: 24px` e você quer o impacto cirúrgico de **cantos `0px` retos**, bordas `1px solid #ccc` e contraste monocromático quebrado apenas por **Azul Cobalto Elétrico (`#1b30fc`)** no hover

## Por que funciona (regras técnicas chave)
1. **Troca de "Voz Tipográfica" no Eixo Vertical (`200ms`):**
   - Em vez de só mostrar um texto menor embaixo do título, o card quadrado (`1:1`) troca completamente de personalidade tipográfica ao passar o mouse usando a curva rápida `cubic-bezier(0.06, 0.24, 0.44, 1)`:
     - **Repouso:** título grande e leve em **Sans-Serif** (`34px`, `font-weight: 300`, `top: 50%`) sobre scrim `rgba(0,0,0,0.6)`.
     - **Hover:** o título Sans desce e some (`top: 50% → 60%`, `opacity: 1 → 0`), enquanto a descrição técnica em **Monospace** (`18px`, `Source Code Pro` / `Google Sans Mono`) desce do alto para o centro exato (`top: 40% → 50%`, `opacity: 0 → 1`) e o fundo escurece sutilmente!
2. **Cards de Arquivo `0px` com Vídeo Reset + Duplo CTA Cobalto (`#1b30fc`):**
   - Moldura `1px solid #ccc` com cantos `0px`. No hover/focus, a capa estática some, o `<video>` começa do frame `0` (resetando `currentTime = 0` ao sair) sob um scrim de `150ms` (preto `70%` ou tingido pela cor tema da coleção, ex.: `rgba(0, 0, 255, 0.7)`), revelando dois botões retangulares empilhados (`225px`, um sólido `#fff` e um vazado `1px solid #fff`) que acendem em **azul cobalto puro `#1b30fc`** ao tocar!
3. **Acessibilidade para GIFs/Loops (`.gif-pause-btn`):** mini botão `30×30px` discreto no canto superior direito para pausar thumbnails animadas trocando pela imagem estática sem disparar o clique do card.

## Prompt pronto

```text
Construa uma grade de galeria brutalista-editorial "Typographic Voice-Swap & Electric Cobalt Gallery" inspirada no site experiments.withgoogle.com:

- Estética: fundo `#ffffff`, header/footer `#000000`, zero cantos arredondados (`border-radius: 0` em todos os cards e botões), molduras hairline `1px solid #cccccc` e acento único de interação em azul cobalto elétrico (`#1b30fc`). Use a curva `cubic-bezier(0.06, 0.24, 0.44, 1)`.
- Variante 1 — Cards de Coleção (Troca Vertical de Voz Tipográfica em `200ms`):
  - Card `aspect-ratio: 1 / 1` com imagem/vídeo de fundo e scrim escuro (`rgba(0,0,0,0.6)`).
  - Título em repouso: Sans-Serif leve (`32px–34px`, `font-weight: 300`, centralizado em `top: 50%`). No hover do card, mova para `top: 60%` com `opacity: 0`.
  - Subtítulo técnico: Monospace (`16px–18px`, posicionado inicialmente em `top: 40%` com `opacity: 0`). No hover do card, deslize para `top: 50%` com `opacity: 1`.
- Variante 2 — Cards de Projeto (Preview em Vídeo + Duplo Botão `0px`):
  - Metadados acima da mídia em fonte monoespaçada uppercase (`13px`, `font-weight: 600`, `letter-spacing: 0.3px`).
  - No hover/focus da caixa de mídia (`1px solid #ccc`), inicie o vídeo muted desde `0s` e revele em `150ms` um overlay `rgba(0,0,0,0.7)` com dois botões retangulares `0px` (`225px` de largura, uppercase mono `12px`): um primário branco sólido (`#fff` / texto `#000`) e um secundário vazado (`1px solid #fff`), ambos acendendo em `#1b30fc` com texto `#fff` no hover.
```

## Referências técnicas observadas
- **Site original:** `https://experiments.withgoogle.com` e `https://experiments.withgoogle.com/experiments` (`/static/css/style.css`).
