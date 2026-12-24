# Ant Design 24-Column Fluid Bento Cards (Grid de 24 Colunas com Cards Assimétricos Expansíveis)

**Inspiração:** Ant Design (`24 columns` Grid System) — vitrine *jackluos*  
**Tags:** `grid`, `24-columns`, `bento-grid`, `cards`, `assimetrico`, `expansivel`, `animacao`, `dark-mode`, `ant-design`

**Resumo:** Três cards verticais de mídia lado a lado (`Ember`, `Tidal`, `Jade`) ancorados sobre uma grade arquitetônica visível de **24 colunas**, trocando fluidamente suas proporções assimétricas (`11 col / 7 col / 6 col` ↔ `7 col / 11 col / 6 col`, sempre somando 24) com rótulos de coluna atualizados em tempo real.

## Quando usar
- Galerias de projetos, showcases de mídia, bento grids editoriais e seções de "destaque interativo" onde clicar ou passar o mouse em um card expande seu peso visual sem quebrar o alinhamento da grade
- Dashboards complexos onde 12 colunas não oferecem granularidade suficiente para composições assimétricas equilibradas (como `11 + 7 + 6` ou `10 + 9 + 5`)

## Por que funciona (regras técnicas chave)
1. **Granularidade de 24 colunas:** Enquanto grids de 12 colunas só permitem passos grossos (~8.3% cada), o sistema de 24 colunas do Ant Design (~4.16% por coluna) permite divisões clássicas (2, 3, 4, 6, 8) **e** proporções editoriais assimétricas refinadas (`11 / 7 / 6`) mantendo a soma cravada em `24`.
2. **Transição fluida de proporção (`flex-grow` ou `grid-template-columns`):**
   - Com `display: flex; gap: 12px;` e `flex: var(--cols) 1 0%;` (ou `grid-template-columns: 11fr 7fr 6fr` animado em navegadores modernos), trocar qual card tem foco altera suavemente as larguras (`transition: flex-grow 520ms cubic-bezier(0.22, 1, 0.36, 1)`) enquanto a arte interna usa `object-fit: cover` para nunca distorcer.
3. **Trilha de 24 colunas como textura arquitetônica:** Um backdrop absoluto atrás dos cards com `display: grid; grid-template-columns: repeat(24, 1fr); gap: 6px;` e colunas sutis (`rgba(255,255,255,0.04)`, `border-radius: 4px`) torna o sistema de grid palpável e sofisticado em modo escuro.
4. **O que evitar:** Nunca deixar a soma das colunas divergir de 24 no estado de repouso/foco, e sempre manter o título (canto inferior esquerdo) e o botão Play circular branco (canto inferior direito) com contraste garantido por um `linear-gradient` escuro suave na base do card.

## Prompt pronto

```text
Crie uma galeria interativa de 3 cards baseada no sistema "Ant Design / 24 columns" em fundo escuro (#0D0D0D):

1. Grade Arquitetônica de 24 Colunas ao Fundo:
   - Atrás dos cards, posicione um backdrop absoluto com `display: grid; grid-template-columns: repeat(24, 1fr); gap: 6px;` desenhando 24 barras verticais sutis (`background: rgba(255,255,255,0.04); border-radius: 4px`) que ultrapassam levemente os cards em cima e embaixo.
2. Três Cards Verticais com Troca de Span (soma = 24):
   - Cards: `Ember` (arte líquida dourada/âmbar), `Tidal` (azul/índigo) e `Jade` (ciano/esmeralda), com `border-radius: 18px`, `overflow: hidden`, título bold branco no canto inferior esquerdo e botão Play circular branco (`36px`) no canto inferior direito.
   - Use `display: flex; gap: 12px;` onde cada card recebe `flex: var(--span) 1 0%; transition: flex-grow 520ms cubic-bezier(0.22, 1, 0.36, 1);`.
   - Estado inicial: `11 col`, `7 col`, `6 col`. Ao clicar (ou focar) em qualquer card, ele expande para `11 col` enquanto os outros ajustam dinamicamente para somar `24` (ex.: `7 col`, `11 col`, `6 col`).
3. Rótulos Dinâmicos de Coluna:
   - Abaixo de cada card, exiba o contador alinhado (`11 col`, `7 col`, `6 col`) em cinza claro (`#8b909a`), atualizando instantaneamente conforme a proporção muda.
```

## Referências técnicas observadas
- **Conceito:** Ant Design — *24-Column Grid System* — vitrine *jackluos*.
