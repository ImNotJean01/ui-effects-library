# M3 Expressive Tactile Squish Morph & Variable `GRAD` Axis (Morfismo Tátil de Cantos + Peso Óptico sem Reflow + Molas M3)

**Inspiração:** `https://m3.material.io` (Hero CTA `.mio-button`, Bento Cards `mio-card` e tabela oficial `/styles/motion/overview/specs`)  
**Tags:** `botoes`, `cards`, `bento-grid`, `shape-morph`, `tipografia-variavel`, `spring`, `cubic-bezier`, `tactile`, `google`

## Quando usar
- Botões primários grandes, bento grids de features, cards clicáveis e interfaces de aplicativos modernos (claros ou escuros) que precisam transmitir **física tátil real** ao passar o mouse e clicar
- Sempre que mudar `font-weight` no hover fizer o texto pular de largura ou quebrar linha — o eixo variável `"GRAD"` resolve isso com zero reflow!

## Por que funciona (regras técnicas chave)
1. **Morfismo oposto entre Botões e Cards no Clique (`:active`):**
   - **Botão Pílula (`height: 80px`, `border-radius: 48px`):** ao clicar (`:active`), os 4 cantos se contraem subitamente para `border-radius: 16px` (sensação de apertar uma tecla macia que "achata" nos cantos).
   - **Bento Card (`border-radius: 24px`):** no `:hover`, troca de superfície (`#f8f1f6` → `#dcdaf5` no light, ou `#1c1b1d` → `#45455a` no dark); ao clicar/focar (`:active`), os cantos inflam para fora (`24px` → `48px`).
2. **Eixo Variável `"GRAD"` (Grade) — Engrossa e Afina a Fonte com ZERO Mudança de Largura:**
   - Diferente de `font-weight`, o eixo `"GRAD"` (disponível em `Roboto Flex`, `Google Sans Flex` e `Material Symbols`) engrossa ou afina a tinta das letras mantendo exatamente a mesma caixa horizontal de cada glifo:
     - Repouso: `font-variation-settings: "GRAD" 0, "opsz" 18`
     - Hover no card: `"GRAD" 50` (título ganha presença sutil sem mexer 1 pixel no layout!)
     - Clique (`:active`) no botão ou card: `"GRAD" -50` (tinta comprime junto com o clique físico!)
3. **Curvas Oficiais de Mola M3 Expressive para Web (`Spatial` vs `Effects`):**
   - O Material 3 Expressive separa **movimento/forma** (usa mola com *overshoot* > 1.0) de **cor/opacidade** (sem *overshoot*, para nunca piscar):
     - `--m3-spring-fast-spatial`: `cubic-bezier(0.42, 1.67, 0.21, 0.90)` (`350ms` — quique elástico vivo!)
     - `--m3-spring-default-spatial`: `cubic-bezier(0.38, 1.21, 0.22, 1.00)` (`500ms`)
     - `--m3-spring-fast-effects`: `cubic-bezier(0.31, 0.94, 0.34, 1.00)` (`150ms`–`200ms` para cores/opacidade)

## Prompt pronto

```text
Aplique o sistema tátil "M3 Expressive Shape Squish + Variable Font GRAD + Spatial Springs" inspirado no site m3.material.io:

- Carregue uma fonte variável com suporte ao eixo `GRAD` (como `Roboto Flex` do Google Fonts) e defina os tokens de mola M3 Expressive no `:root`:
  `--spring-fast-spatial: cubic-bezier(0.42, 1.67, 0.21, 0.90);` (350ms — usar em `transform` e `border-radius`)
  `--spring-default-spatial: cubic-bezier(0.38, 1.21, 0.22, 1.00);` (500ms)
  `--spring-fast-effects: cubic-bezier(0.31, 0.94, 0.34, 1.00);` (200ms — usar em `background-color`, `color`, `opacity`)
- Botões CTA Expressivos:
  - Em repouso: pílula generosa (`border-radius: 48px`, `font-variation-settings: "GRAD" 0`).
  - Em `:hover`: `"GRAD" 40` com leve elevação tonal.
  - Em `:active`: comprima `border-radius` para `16px` e `"GRAD" -50` usando `--spring-fast-spatial`, dando resposta física imediata sem alterar o tamanho externo do botão.
- Bento Cards Expressivos (sem drop-shadows em repouso; use camadas tonais `#141314` -> `#1c1b1d` -> `#45455a` no dark ou `#fefbff` -> `#f8f1f6` -> `#dcdaf5` no light):
  - Em repouso: `border-radius: 24px`, título com `"GRAD" 0`.
  - Em `:hover`: mude superfície para container secundário e anime `font-variation-settings` do título para `"GRAD" 50` (zero reflow de linha).
  - Em `:active`: expanda `border-radius` para `48px` e comprima título para `"GRAD" -50`.
```

## Referências técnicas observadas
- **Sites originais:** `https://m3.material.io` e `https://m3.material.io/styles/motion/overview/specs`.
