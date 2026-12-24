# Google Design Asymmetric Dual-Axis Exclusion Cursor (Lente de Cursor com Eixos X/Y Dessincronizados)

**Inspiração:** `https://design.google` (`.CustomCursor_cursor__HzHPF` em toda a revista e carrosséis de artigos)  
**Tags:** `cursor`, `micro-interacao`, `mix-blend-mode`, `exclusion`, `fisica`, `hover`, `editorial`, `google`

## Quando usar
- Portfólios autorais, revistas digitais, galerias de fotografia/design, showcases interativos em desktop (`@media (pointer: fine)`)
- Quando você quer um cursor customizado que pareça **orgânico e líquido** sem precisar de shaders nem bibliotecas pesadas de física

## Por que funciona (regras técnicas chave)
- **O segredo escondido — Assimetria deliberada entre os eixos X e Y (e Largura vs. Altura):** quase todo cursor customizado na web usa o mesmo `lerp` ou a mesma `transition` para `X` e `Y`, o que gera uma linha reta mecânica. O Google Design aplica **tempos diferentes para `top` vs. `left` e `width` vs. `height`**:
  - Ao entrar num alvo (`.-active`): `top 0.20s cubic-bezier(0, 0.1, 0.1, 1)`, `left 0.25s cubic-bezier(0, 0.1, 0.1, 1)`, `width 0.10s ease-in-out`, `height 0.20s ease-in-out`.
  - Ao sair (`.-leaving`): `top 0.50s cubic-bezier(0, 1, 0.1, 1)`, `left 0.35s cubic-bezier(0, 1, 0.1, 1)`.
  - Resultado visual: movimentos diagonais descrevem uma micro-curva natural e o círculo sofre um levíssimo *squash & stretch* quase imperceptível ao crescer de `24×24px` para `40×40px`!
- **Lente de inversão óptica (`mix-blend-mode: exclusion`):** disco `#ffffff` puro que inverte as letras de botões, títulos e imagens exatamente dentro da circunferência da lente, sem nunca tampar a leitura do que está embaixo.
- **Morfismo contextual de forma:** sobre links/botões cresce de `24px` para `40px`; sobre checkboxes/toggles (`.-is-checked`) vira um quadrado arredondado (`border-radius: 8px`).

## Prompt pronto

```text
Crie um cursor customizado para desktop (`@media (pointer: fine)`) "Asymmetric Dual-Axis Exclusion Lens Cursor" inspirado no site design.google:

- Renderize um elemento fixo (`position: fixed; pointer-events: none; z-index: 1000; transform: translate3d(-50%, -50%, 0)`) com `width: 24px; height: 24px; border-radius: 999px; background: #ffffff; mix-blend-mode: exclusion`. Oculte o cursor nativo apenas quando o ponteiro fino estiver ativo na janela (desative totalmente em touch ou `prefers-reduced-motion`).
- Atualize `top` e `left` no `pointermove`, aplicando transições propositalmente assimétricas entre os eixos X e Y para criar arco orgânico e micro squash-and-stretch:
  - Estado ativo sobre elementos interativos (`a, button, [data-cursor-target]`): expanda para `40px × 40px` usando `transition: top 200ms cubic-bezier(0, 0.1, 0.1, 1), left 250ms cubic-bezier(0, 0.1, 0.1, 1), width 100ms ease-in-out, height 200ms ease-in-out`.
  - Estado normal/saída: retorne a `24px × 24px` com `transition: top 320ms cubic-bezier(0, 1, 0.1, 1), left 240ms cubic-bezier(0, 1, 0.1, 1), width 100ms ease-out, height 200ms ease-out`.
- Sobre toggles/checkboxes (`[role="switch"], input[type="checkbox"]`), morfe `border-radius` de `999px` para `8px`.
```

## Referências técnicas observadas
- **Site original:** `https://design.google` (`.CustomCursor_cursor__HzHPF`, `.-active`, `.-leaving`, `.-is-checked`).
