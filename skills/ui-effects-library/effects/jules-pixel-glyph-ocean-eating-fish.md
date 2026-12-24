# Jules Sinusoidal Pixel-Glyph Ocean & Trail-Eating Fish (Oceano de Glifos 3×3 com Peixes que Esculpem Trilhas)

**Inspiração:** `https://jules.google` (background `PixelCanvas` da seção *Capabilities* e pré-footer)  
**Tags:** `background`, `canvas`, `pixel-art`, `matrix`, `sine-wave`, `generativo`, `retro`, `8-bit`, `google`

## Quando usar
- Backgrounds de seções escuras de destaque (features, capacidades técnicas, rodapés CTA) que precisam de textura viva sem usar gradientes borrados nem partículas clichês
- Excelente divisor orgânico entre duas seções graças à borda superior recortada em onda senoidal pixelada

## Por que funciona (regras técnicas chave)
- **Matriz de micro-glifos `3×3` em vez de quadrados chapados:** o canvas divide a área em células de `patternCellSize = pixelSize * 3` (`pixelSize` responsivo entre `5px` e `8px`). Cada célula desenha um micro-símbolo `3×3` em `#36087b` sobre `#1d0245`: cruz `+`, `×`, ponto central `·`, barra `—`, pipe `|`, cantos ou célula vazia.
- **Mutação sutil controlada (`750ms`):** a cada `750ms`, apenas ~20 células aleatórias mudam de glifo (`15%` de chance de variante), criando um cintilar de terminal vivo super calmo que nunca distrai da leitura dos cards por cima.
- **Costa superior em onda senoidal em degraus (pixel shoreline):** as colunas superiores são omitidas se `row < offset + amplitude * sin((col / totalCols) * 2π * freq)` (`amp: 2.5`, `freq: 2`, `offset: 4`), formando uma onda retrô crocante sem SVG extra.
- **Agentes autônomos que deixam rastro ("Glyph-Eating Fish"):** a cada `250ms`, 8 pequenos sprites `4×3` pixels (em ciano elétrico `#52e7fb` e violeta `#642cc2`) nadam horizontalmente pela matriz (com `10%` de chance de subir/descer 1 linha, respeitando o topo da onda) e **apagam o glifo sob o nariz** gravando o índice vazio `[[0,0,0],[0,0,0],[0,0,0]]` — esculpindo trilhas escuras orgânicas que depois vão se regenerando lentamente!

## Prompt pronto

```text
Crie um background generativo em Canvas 2D "Sinusoidal 3x3 Pixel-Glyph Ocean with Trail-Carving Fish" inspirado no PixelCanvas do site jules.google:

- Fundo base `#1d0245` e cor dos glifos `#36087b`, com `imageSmoothingEnabled = false`.
- Calcule `pixelSize` responsivamente (`clamp(5, 8, Math.round(width / 190))`) e monte uma grade de células `3×3` pixels (`cellSize = pixelSize * 3`).
- Defina 7 matrizes binárias `3×3`: ponto central, cantos, sinal `+`, traço horizontal, barra vertical, `×` e vazio (`0`).
- Recorte a borda superior da grade seguindo uma onda senoidal em degraus: oculte células onde `row < 4 + 2.5 * Math.sin((col / cols) * Math.PI * 4)`.
- A cada `750ms`, sorteie ~20 células da grade para alternar suavemente entre o glifo base e variantes (regenerando gradualmente áreas vazias).
- A cada `250ms`, mova 6 a 8 criaturas pixeladas `4×3` (`[[0,1,1,1],[1,1,1,1],[0,1,1,1]]`, espelhadas conforme direção `dx = ±1`) nas cores `#52e7fb` (ciano) e `#642cc2` (roxo):
  - Ao avançar, apague a célula da grade tocada pela ponta frontal da criatura (definindo-a como vazia), deixando um rastro esculpido pela matriz.
- Pause o loop via `IntersectionObserver` quando fora da tela.
```

## Referências técnicas observadas
- **Site original:** `https://jules.google` (`Capabilities.XuWWWfyn.js`, `general.SDNfqQDG.js`).
