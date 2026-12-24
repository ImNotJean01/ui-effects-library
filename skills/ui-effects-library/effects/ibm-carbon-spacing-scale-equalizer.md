# IBM Carbon Spacing Scale LED Equalizer (Escala de Espaçamento Tokenizada + Equalizador LED Simétrico)

**Inspiração:** IBM Carbon Design System (`Spacing scale` — `$spacing-05` / `$spacing-06`) — vitrine *jackluos*  
**Tags:** `spacing-scale`, `tokens`, `equalizer`, `data-viz`, `audio`, `led`, `canvas`, `dark-mode`, `ibm-carbon`

**Resumo:** Visualização de equalizador de áudio simétrico composto por 21 colunas de segmentos LED horizontais (gradiente térmico azul cobalto nas pontas → azul-gelo incandescente no eixo central) cujo passo horizontal respira entre tokens oficiais da escala IBM Carbon (`$spacing-05 / 16 px` ↔ `$spacing-06 / 24 px`).

## Quando usar
- Visualizadores de voz/áudio para assistentes de IA, podcasts, sintetizadores web ou páginas de tecnologia de som
- Gráficos de barras minimalistas, telemetria em tempo real e demonstrações interativas de escala de espaçamento / densidade em dashboards técnicos

## Por que funciona (regras técnicas chave)
1. **Escala de tokens determinística (IBM Carbon):** Em vez de escolher pixels arbitrários, a distância horizontal entre colunas salta entre degraus nomeados da escala (`$spacing-03 = 8px`, `$spacing-05 = 16px`, `$spacing-06 = 24px`). A leitura em monospace (`$spacing-05 / 16 px`) reforça o rigor de engenharia.
2. **Simetria vertical + Luminância no eixo central:** Cada uma das 21 colunas empilha pequenos retângulos horizontais (`width: 8px`, `height: 3px`, `border-radius: 1.5px`, `gap: 2.5px`) espelhados para cima e para baixo a partir do centro. Os segmentos próximos ao centro usam branco-azulado brilhante (`#dbeafe` → `#93c5fd`) enquanto as extremidades caem para azul profundo (`#1d4ed8` → `#1e3a8a`), criando profundidade ótica natural + um leve halo radial azul atrás do conjunto.
3. **Animação orgânica desacoplada do spacing:** As alturas das 21 colunas modulam suavemente via soma de senoides (envelope de onda de áudio), enquanto o espaçamento horizontal (`gap` ou passo `dx` no canvas) interpola suavemente (`lerp`) entre `16px` e `24px`.
4. **O que evitar:** Não esticar a largura dos segmentos LED quando o espaçamento aumenta — apenas o **intervalo entre colunas** deve mudar, mantendo a nitidez geométrica dos segmentos.

## Prompt pronto

```text
Crie um equalizador LED simétrico guiado pela escala de espaçamento IBM Carbon ("IBM / Spacing scale") em fundo escuro (#0D0D0D):

1. Estrutura das 21 Colunas LED:
   - Renderize 21 colunas verticais simétricas a partir do eixo horizontal central.
   - Cada coluna é composta por pequenos segmentos retangulares horizontais (width: 8px, height: 3px, radius: 1.5px, espaçamento vertical: 3px) com largura fixa (nunca distorcer a largura dos segmentos).
   - Cor por distância do centro: segmentos centrais em azul-gelo brilhante (#e0f2fe / #93c5fd) fazendo fade progressivo até azul cobalto profundo (#2563eb / #1e3a8a) nas pontas, sobre um halo radial sutil azul atrás da onda.
2. Escala de Tokens Carbon (`$spacing-05` ↔ `$spacing-06`):
   - Interpole suavemente (transition 520ms cubic-bezier(0.22, 1, 0.36, 1) ou lerp em Canvas) o passo horizontal entre as colunas entre `16px` (`$spacing-05`) e `24px` (`$spacing-06`), disparado por clique/toggle ou ciclo automático.
   - Exiba abaixo da visualização um rótulo técnico limpo em fonte monospace cinza clara (`#8e939e`): `$spacing-05  /  16 px` atualizando em sincronia para `$spacing-06  /  24 px`.
```

## Referências técnicas observadas
- **Conceito:** IBM Carbon Design System — *Spacing Scale (`$spacing-01`..`$spacing-13`)* — vitrine *jackluos*.
