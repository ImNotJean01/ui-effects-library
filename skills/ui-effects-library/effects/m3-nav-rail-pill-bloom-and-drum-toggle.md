# M3 Navigation Rail Pill Bloom, Variable Icon Physics & Drum Toggle (Cápsula Expansiva + Switch Tambor Mecânico + Onda SVG Infinita)

**Inspiração:** `https://m3.material.io` (Navigation Rail lateral `88px`, `mio-toggle-switch` e divisor `.squiggle` do rodapé)  
**Tags:** `sidebar`, `nav-rail`, `toggle`, `switch`, `icones-variaveis`, `svg-pattern`, `micro-interacao`, `app-ui`, `google`

## Quando usar
- Sidebars compactas (`Navigation Rail` de `80px–88px`) em dashboards, web apps, documentações ou portfólios interativos
- Botões de alternância de tema (Light/Dark Mode) ou som/animação onde um switch comum parece sem graça
- Divisores horizontais de seção/rodapé que precisam de uma linha senoidal contínua perfeita em qualquer largura de monitor sem esticar nem distorcer

## Por que funciona (regras técnicas chave)
1. **Cápsula Ativa com Bloom Horizontal + Física de Traço no Ícone (`wght` + `FILL`):**
   - Atrás do ícone ativo na sidebar, um pseudo-elemento `::before` (`border-radius: 100px`) nasce do centro expandindo horizontalmente de `transform: scaleX(0.32)` (`opacity: 0`) para `scaleX(1)` (`opacity: 1`).
   - Ao mesmo tempo, o ícone variável (`Material Symbols Outlined`) reage fisicamente ao toque:
     - `:hover` → traço engrossa (`"wght" 600`)
     - `:active` (clique pressionado) → traço afina sob pressão (`"wght" 300`)
     - `.active` (selecionado) → ícone preenche sólido (`"FILL" 1, "wght" 400`) e o label sobe para `"GRAD" 125`!
2. **Switch Tambor Vertical ("Slot-Reel Toggle" `48×48px`):**
   - Em vez de girar ou trocar o ícone seco, o botão circular (`48×48px`, `overflow: hidden`, `outline: 1px solid`) empilha dois blocos `48×48px` (ex.: Lua em cima, Sol embaixo) dentro de uma `.track`. Clicar move a `.track` por `transform: translateY(-48px)` em `300ms cubic-bezier(0.2, 0, 0, 1)` como um tambor mecânico de câmera analógica.
3. **Divisor Senoidal Infinito sem Distorção (`<pattern userSpaceOnUse>`):**
   - Um `<svg width="100%" height="8">` preenche um `<rect width="100%" height="100%">` com um `<pattern width="91" height="8" patternUnits="userSpaceOnUse">`. Assim a onda mantém exatamente a mesma frequência e espessura de traço de `320px` até `4K`, herdando a cor do tema via CSS `stroke`!

## Prompt pronto

```text
Implemente 3 micro-componentes de alta precisão inspirados na Navigation Rail e no Footer do site m3.material.io:

1. Navigation Rail com Pill Bloom & Física de Ícone Variável:
   - Cada item da rail possui um badge indicador (`::before`, `border-radius: 999px`) que anima de `opacity: 0; transform: scaleX(0.32)` para `opacity: 1; transform: scaleX(1)` quando ativo.
   - Use Material Symbols variável nos ícones transicionando `font-variation-settings`: repouso `"FILL" 0, "wght" 400`, hover `"FILL" 0, "wght" 600`, clique `:active` `"FILL" 0, "wght" 300` e item selecionado `"FILL" 1, "wght" 400`.
2. Switch Circular Tipo Tambor ("Slot-Reel Toggle" para Dark/Light mode):
   - Botão circular `48px × 48px` (`border-radius: 999px; overflow: hidden; border: 1px solid var(--border)`).
   - Dentro, coloque uma `.track` flex-col de `96px` de altura contendo 2 células `48px × 48px` centralizando os dois estados (ex.: ícone `dark_mode` e ícone `light_mode`).
   - Alterne `transform: translateY(0)` e `transform: translateY(-48px)` com `transition: transform 300ms cubic-bezier(0.2, 0, 0, 1)`.
3. Divisor Senoidal Infinito Responsivo:
   - Use `<svg width="100%" height="8" aria-hidden="true">` com `<pattern id="squiggle" width="91" height="8" patternUnits="userSpaceOnUse">` repetindo uma curva Bezier suave (`stroke: currentColor` em baixa opacidade) aplicada em `<rect width="100%" height="100%" fill="url(#squiggle)" />`.
```

## Referências técnicas observadas
- **Site original:** `https://m3.material.io` (`.section-link`, `mio-toggle-switch`, `svg.squiggle`).
