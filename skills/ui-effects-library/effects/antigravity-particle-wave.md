# Antigravity Particle Wave (Anel Magnético de Partículas — WebGL2 SDF)

**Inspiração:** `https://antigravity.google/oauth-callback`  
**Protótipos no Doop:**
- Hero completo (Canvas 2D + controles): https://doop.design/c/UB8wPX_cIB
- Versão WebGL2 pura (SDF Instanced Shader): https://doop.design/c/XrupdoAX6Q (frame `Antigravity — Interactive WebGL Particle Background`)

**Tags:** `background`, `hero`, `webgl2`, `glsl`, `sdf`, `canvas`, `interativo`, `mouse`, `spring-physics`, `google`

## Quando usar
- Hero sections minimalistas (fundo claro `#ffffff` ou modo escuro `#0b0d12`)
- Páginas de login, onboarding, OAuth callback ou landing pages de produtos de tecnologia/IA
- Portfólios modernos que precisem de movimento interativo em 60fps reais sem poluir a leitura

## Por que funciona (regras de ouro — versão v2 WebGL2)
- **Zero dependências externas:** WebGL2 puro (`#version 300 es`) com `drawArraysInstanced` — sem precisar baixar Three.js nem depender de CDN.
- **Grid hexagonal com jitter orgânico:** espaçamento ~18px (`rowH = s * 0.866`) + jitter determinístico (`mulberry32`, 78%) para evitar aparência de grade dura.
- **Anel vazado (annulus) com `innerMask`:** centro completamente limpo ao redor do cursor; ativação suave apenas na faixa circular (`ringR ≈ 280px`, `bandW ≈ 88px`).
- **Sem glow/blur genérico:** nunca usar `radial-gradient` borrado seguindo o mouse.
- **Morfismo ponto → cápsula via SDF analítico na GPU:** no fragment shader, cada instância desenha uma cápsula nítida com antialiasing ajustado ao `dpr` (`length(vec2(max(abs(x) - halfLen, 0.0), y)) - capR`), saindo de pontinhos de repouso (`~0.56px` raio) para tracinhos radiais (`4.4–8.0px`) apontando para o centro do anel.
- **Ondulação orgânica com Simplex Noise 3D na GPU:** 2 oitavas de `snoise` deformando o raio e a largura da faixa continuamente, mesmo com o mouse parado.
- **Física de mola amortecida de 2ª ordem:** `OMEGA = 4.9`, `ZETA = 0.96` (~0.95s–1.1s de acomodação) — muito mais natural e orgânico que um `lerp` linear simples.
- **Tokens CSS configuráveis:** lê `--color-particle-bg`, `--color-particle-rest` e `--color-spectrum-{blue,purple,magenta,red,orange,yellow}` com fallback automático (azul `#1a73e8` → roxo `#8e24aa` → magenta `#e91e63` → vermelho `#ea4335` → laranja `#ff6d00` → amarelo `#fbbc04`).

## Prompt pronto

```text
Crie um background interativo em WebGL2 puro (sem bibliotecas externas, usando instanced rendering + GLSL 300 es, com fallback para Canvas 2D se WebGL2 não estiver disponível) no estilo do campo de partículas do site antigravity.google:

- NÃO use radial-gradient, glow ou luz borrada seguindo o mouse.
- Canvas fixo em tela cheia (position: fixed; inset: 0; pointer-events: none; z-index: 0) com suporte a DPR até 2.5x sobre fundo branco (#ffffff, configurável via CSS custom properties).
- Distribuição das partículas: grade hexagonal (spacing ~18px) com jitter orgânico determinístico (mulberry32, ~78%) + leve flutuação senoidal contínua.
- Estado de repouso: pontinhos minúsculos e sutis (~1px de diâmetro, cinza escuro em baixa opacidade).
- Anel (annulus) interativo com centro limpo: raio base ~280px e faixa ~88px, aplicando máscara interna (innerMask) para manter o centro ao redor do cursor vazio e limpo.
- Deformação orgânica na GPU: 2 oitavas de Simplex Noise 3D (snoise) modulando o raio e a largura da faixa continuamente para que o anel respire e ondule mesmo com o mouse parado.
- Morfismo e orientação radial via SDF: partículas atingidas pela faixa alongam-se em cápsulas/tracinhos nítidos (4.4–8px) com antialiasing analítico por SDF (sem blur), rotacionadas apontando radialmente para o centro do anel.
- Física de mola amortecida de 2ª ordem (OMEGA = 4.9, ZETA = 0.96, ~1s de acomodação) perseguindo pointermove e touchmove suavemente.
- Cores espectrais configuráveis por tokens CSS: transição suave na faixa ativa entre azul (#1a73e8), roxo (#8e24aa), magenta (#e91e63), vermelho (#ea4335), laranja (#ff6d00) e amarelo (#fbbc04), voltando para cinza neutro nas bordas.
```
