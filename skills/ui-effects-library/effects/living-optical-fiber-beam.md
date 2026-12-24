# Living Optical Fiber Beam (32 Fibras Ópticas Curvas pelo Site Inteiro + Onda Lenta Viscosa em 120fps)

**Tags:** `background`, `full-page`, `canvas-2d`, `120fps`, `optical-fiber`, `catmull-rom`, `slow-wave`, `viscous-spring`, `float32array`, `gpu-translate3d`, `photons`, `obsidian`, `telecom`, `b2b`

**Resumo:** Aesthetic orgânico estilo fotografia de longa exposição com 32 fibrinhas ópticas curvas translúcidas (`#6e080e` → `#dc2028` nas bordas e `#ff9b9b` → `#ffe2df` no núcleo, ~22% de fios levemente mais soltos serpenteando ao redor do feixe) fazendo curvas suaves por todas as seções do site inteiro, com respiração serena em *slow-motion*, pulsos fotônicos contínuos e **reação em onda única, larga e bem lenta** (`OMEGA = 1.45`, `ZETA = 1.15` super-amortecida, ~2,6s de acomodação sem rebote) quando o mouse passa perto — rodando a 120fps cravados (`0 bytes` de Garbage Collection por frame).

## Quando usar
- Páginas completas B2B / institucionais de tecnologia, telecomunicações, fibra óptica, redes ou IA em fundo escuro (`#0b0b0f`) onde várias fibras luminosas orgânicas devem costurar todas as seções da página e reagir com fluidez lenta e elegante (como seda na água) sem parecer fio nervoso/macarrão e sem pesar na rolagem.

## Por que funciona (Aesthetic + Onda Lenta + Performance 120fps)
- **Aesthetic orgânico de longa exposição:** Sem faixas grossas chapadas por baixo — apenas os 32 filamentos translúcidos individuais sobrepostos naturalmente (`halfWidth` entre `26px` e `44px`, `22%` com `sway: 0.72` e `78%` com `sway: 0.20`), respirando bem devagar (`waveSpeed: 0.32..0.54`).
- **Campo 1D Viscoso de Onda Lenta (`spWaveShift` + `spWaveVel` compartilhados):**
  - **Cursor virtual lento (`OMEGA_M = 2.1`, `ZETA_M = 1.08`):** filtra movimentos bruscos da mão antes de tocar na curva.
  - **Domo largo e macio (`PROX_R = 420px`, `smoothstep²`):** dentro de 420px, gera **uma única ondulação ampla e discreta** (máx. `±22px`) combinando o deslize suave do cursor (`Math.tanh(normalVel / 250) * 18`) e leve presença (`Math.tanh(across / 160) * 10`).
  - **Mola super-amortecida + difusão 1D (`OMEGA_W = 1.45`, `ZETA_W = 1.15`, `DIFFUSION = 22`):** espalha a curvatura lentamente pelos pontos vizinhos (~2,6s de retorno suave, **zero rebote** e **zero vibração com o mouse parado**), somando `spWaveShift[i]` igualmente aos 32 fios e aos fótons.
- **O que evitar:** NUNCA usar senoides temporais rápidas sob o cursor (ex.: `sin(time * 5.8)`) nem múltiplos ripples curtos de alta frequência (`> 1 Hz`), pois fazem o feixe parecer um "macarrão" chacoalhando. NUNCA usar `backdrop-filter: blur()` em cards grandes sobre o `<canvas fixed>`.
- **120fps Zero-GC:** Spline Catmull-Rom pré-computada apenas no mount/resize em `Float32Array`, recorte apenas da fatia visível na tela (`1x` DPR) em 8 chamadas `ctx.stroke()` agrupadas por cor + paralaxe global lenta (`±20px` X, `±15px` Y, `OMEGA_P = 1.75`, `ZETA_P = 1.06`) via GPU `translate3d`.

## Prompt pronto

```text
Crie um fundo vivo de 32 fibras ópticas curvas atravessando o site inteiro em fundo obsidian (#0b0b0f) a 120fps (zero lag, zero bibliotecas externas) usando um <canvas class="pointer-events-none fixed -inset-12 z-0 h-[calc(100%+6rem)] w-[calc(100%+6rem)] will-change-transform">:

1. Aesthetic de 32 fibrinhas orgânicas (longa exposição): sem faixa sólida chapada por baixo; desenhe 32 filamentos individuais translúcidos (bordas rubi #6e080e, #a81019, #dc2028 com alpha 0.44 e miolo incandescente #ff9b9b, #ffe2df com alpha 0.76), com meia-largura variável (26px a 44px), ~22% dos fios levemente mais soltos (sway 0.72 vs 0.20) e respiração ambiente bem lenta (waveSpeed 0.32 a 0.54).
2. Curvas suaves pelo site todo em Float32Array: pré-calcule (apenas no mount/resize) uma spline Catmull-Rom centrípeta com ~19 âncoras fazendo curvas elegantes do Hero até o rodapé (0..pageHeight), salvando x, y, hw, nx, ny, spWaveShift e spWaveVel em Float32Arrays planos (zero alocação por frame).
3. Onda única, larga e bem lenta ao aproximar o mouse (sem efeito "macarrão"):
   - Filtre o cursor por uma mola lenta super-amortecida (OMEGA = 2.1, ZETA = 1.08) para eliminar movimentos bruscos.
   - Em um raio amplo de 420px (domo smoothstep²), aplique um alvo suave e largo (máx. ±22px) combinando a passagem normal do cursor lento (tanh(normalVel / 250) * 18) e leve presença (tanh(across / 160) * 10) — sem senoide rápida no tempo para não vibrar com o mouse parado.
   - Integre spWaveShift[i] e spWaveVel[i] com mola 1D super-amortecida + difusão vizinha suave (OMEGA = 1.45, ZETA = 1.15, DIFFUSION = 22, ~2.6s de retorno em câmera lenta sem rebote), somando spWaveShift[i] igualmente aos 32 fios e aos fótons.
4. Renderização 120fps e rolagem sem lag: em 1x DPR, desenhe apenas a fatia visível na viewport agrupando os 32 fios pelas 7 cores (7 ctx.stroke()) + 1 ctx.stroke() para os pulsos fotônicos (#ffe5e2); aplique paralaxe global discreta e lenta (±20px X, ±15px Y, OMEGA = 1.75, ZETA = 1.06) via GPU translate3d e NÃO use backdrop-filter: blur() nos cards grandes sobre o canvas fixo.
```

## Referências / Protótipos
- **Protótipo no Doop:** https://doop.design/c/-By2mNJhAU
- **Stack de referência:** Vue 3 + TypeScript + Canvas 2D (`Float32Array`, 120fps)
