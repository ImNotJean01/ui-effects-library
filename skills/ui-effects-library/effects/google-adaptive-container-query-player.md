# Google Adaptive Layout Container-Query Card (Player Adaptativo por Largura de Container)

**Inspiração:** Google Material Design 3 (`Adaptive Layout`) — vitrine *jackluos*  
**Tags:** `adaptive-layout`, `container-queries`, `cards`, `media-player`, `responsivo`, `micro-interacao`, `dark-mode`, `google`

**Resumo:** Card de mídia único que reorganiza sua própria anatomia em tempo real conforme a largura do container é arrastada ou redimensionada (CSS `@container`), migrando o botão Play de dentro da capa do álbum para uma barra de controles completa (`|<`, `||`, `>|`), expandindo a waveform de áudio e revelando título/subtítulo completos sem quebra brusca.

## Quando usar
- Widgets de dashboard, bento grids, sidebars redimensionáveis e painéis split-screen onde o mesmo componente precisa viver bem em slots estreitos (`280px`) e largos (`480px+`)
- Cards de player de áudio/vídeo, cards de status de IA ou cards de produto que precisam de densidade adaptativa sem depender de media queries da janela (`@media`)

## Por que funciona (regras técnicas chave)
1. **Arquitetura orientada a `@container` (não `@media`):** Defina `container-type: inline-size; container-name: media-card;` no card. Assim o componente se adapta ao espaço que *realmente* recebeu, independente do tamanho do monitor.
2. **Dois estados anatômicos claros (Compacto → Expandido):**
   - **Compacto (`< 380px`):** Título e subtítulo usam `white-space: nowrap; overflow: hidden; text-overflow: ellipsis;` (`Afterg...`); o botão circular branco de Play (`36px`) fica sobreposto no canto inferior direito da capa do álbum; abaixo da waveform aparece apenas o controle secundário compacto (`|<`).
   - **Expandido (`>= 380px`):** O título (`Afterglow`) e subtítulo (`Kora / Daylight EP`) respiram por completo; novas barras surgem dinamicamente na waveform (laranja `#f97316` na porção reproduzida, cinza `#52525b` na restante); o Play sai da capa e se transforma em um botão circular maior (`46px`) centralizado com Pause (`||`), ladeado por Anterior (`|<`) e Próximo (`>|`).
3. **Continuidade visual na transição:** Use `transition: all 320ms cubic-bezier(0.22, 1, 0.36, 1)` nas propriedades de opacidade, escala e largura para que a mutação de layout pareça coreografada, não um corte seco.
4. **O que evitar:** Evitar `overflow: visible` no texto sem `min-width: 0` no filho flex/grid (sem `min-width: 0`, o `text-overflow: ellipsis` não funciona em layouts flex).

## Prompt pronto

```text
Implemente um card de player musical adaptativo baseado em CSS Container Queries ("Google / Adaptive Layout") em fundo escuro (#0D0D0D):

1. Container & Resize:
   - Superfície do card: `background: #1a1b1f`, `border: 1px solid rgba(255,255,255,0.08)`, `border-radius: 24px`, `padding: 16px`, `container-type: inline-size`.
   - Grid interno de 2 colunas: capa quadrada à esquerda (`148px × 148px`, `border-radius: 16px`) e coluna de metadados/controles à direita (`min-width: 0; flex: 1`).
2. Estado Compacto (largura < 380px):
   - Metadados: label `NOW PLAYING` (10px uppercase, `#8e9199`), título bold branco e subtítulo com `text-overflow: ellipsis`.
   - Botão Play circular branco (`36px`) posicionado sobre o canto inferior direito da capa (`position: absolute; right: 10px; bottom: 10px`).
   - Waveform horizontal exibindo menos barras (porção tocada em laranja `#f07444`, restante em `#4b4e57`) e apenas o ícone `|<` abaixo.
3. Estado Expandido (`@container (min-width: 380px)`):
   - O botão Play sobre a capa faz fade-out (`opacity: 0; scale: 0.7; pointer-events: none`).
   - A waveform exibe todas as barras e a barra inferior revela o transporte completo centralizado: `|<`, botão circular branco grande (`44px`) com `||`, e `>|`.
   - Adicione uma alça lateral direita arrastável (ou slider de largura) para testar a adaptação contínua em tempo real.
```

## Referências técnicas observadas
- **Conceito:** Google Material Design 3 — *Adaptive Layouts & Canonical Breakpoints* + CSS Container Queries (`@container`) — vitrine *jackluos*.
