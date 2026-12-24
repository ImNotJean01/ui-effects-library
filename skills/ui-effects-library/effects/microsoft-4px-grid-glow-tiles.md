# Microsoft 4px Spatial Grid & Translucent Glow Tiles (Grid 4px + Tiles de Vidro Luminoso + Cotas Dinâmicas)

**Inspiração:** Microsoft Fluent 2 (`4 px grid`) — vitrine *jackluos*  
**Tags:** `grid`, `spacing`, `4px-grid`, `tiles`, `icones`, `glassmorphism`, `glow`, `hover`, `dark-mode`, `microsoft`

**Resumo:** Fileira de 5 tiles *squircle* translúcidos com brilho cromático difuso (azul, roxo, rosa, âmbar e turquesa), borda especular iluminada e amplificação elástica no hover, organizados sobre o **grid espacial de 4 px** do Fluent 2 — alternando espaçamentos múltiplos exatos (`8 px` ↔ `16 px`) acompanhados por cotas técnicas (`|---|`) abaixo dos intervalos.

## Quando usar
- Docks de aplicativos, barras de ferramentas criativas, seletores de modo/ferramenta e seções de "ecossistema / integrações" em landing pages dark
- Documentações de design system, páginas de produto dev-tool e interfaces que querem transmitir precisão matemática + acabamento tátil premium

## Por que funciona (regras técnicas chave)
1. **Ritmo estrito de múltiplos de 4 px:** Tamanho do tile (`64px × 64px` = 16×4), `border-radius: 16px` (4×4), ícones `24px` (6×4), e gaps alternando apenas em múltiplos exatos (`8px` = 2×4, `16px` = 4×4). Isso elimina desalinhamento sub-pixel em telas 1x e 2x.
2. **Materialidade "Glossy Frosted Tile" com cor própria:** Cada tile usa uma variável `--accent` e combina:
   - Gradiente de superfície translúcido (`linear-gradient(155deg, color-mix(in srgb, var(--accent) 28%, #16181e), rgba(18, 20, 26, 0.9))`)
   - Halo externo suave (`box-shadow: 0 12px 28px -6px color-mix(in srgb, var(--accent) 45%, transparent), inset 0 1px 0 rgba(255,255,255,0.22)`)
   - No `:hover`, o tile cresce (`transform: scale(1.14) translateY(-2px)`) e o halo intensifica, criando sensação física de elevação.
3. **Cotas de medição sincronizadas (`|---|`):** Pequenas réguas horizontais (`border-top` + terminais verticais de `6px` nas pontas) esticam exatamente junto com o `gap` (`transition: width/gap 420ms cubic-bezier(0.22, 1, 0.36, 1)`), transformando a própria arquitetura de espaçamento em um elemento estético.
4. **O que evitar:** Não usar valores quebrados de gap (como `10px` ou `14px`) nem sombras pretas duras em vez de halos coloridos sutis no dark mode.

## Prompt pronto

```text
Crie uma vitrine interativa de ícones baseada no conceito "Microsoft / 4 px grid" em fundo obsidian (#0D0D0D):

1. Cinco Tiles Squircle Luminosos (64px × 64px, border-radius: 16px):
   - Cores individuais (--accent): Azul/Ciano (#38bdf8, microfone), Roxo (#818cf8, grade 2x2), Rosa/Coral (#f43f5e, ondas de áudio), Âmbar (#f59e0b, relógio) e Turquesa (#14b8a6, sliders).
   - Cada tile tem gradiente translúcido tingido pelo `--accent`, borda `1px solid color-mix(in srgb, var(--accent) 45%, rgba(255,255,255,0.12))`, `inset 0 1px 0 rgba(255,255,255,0.25)` e glow difuso colorido.
   - No hover, aplique `transform: scale(1.14) translateY(-3px)` e intensifique o glow em `280ms cubic-bezier(0.22, 1, 0.36, 1)`.
2. Grid Espacial de 4 px & Cotas Dinâmicas:
   - O container flex usa `gap: var(--grid-gap)` alternável entre múltiplos de 4 px (`8px` e `16px`, com transição suave de `420ms`).
   - Logo abaixo dos 4 espaços entre os tiles, renderize 4 cotas técnicas (`|---|` em `#52525b`) cuja largura acompanha dinamicamente o `--grid-gap`, com um rótulo centralizado em monospace exibindo `8 px` ou `16 px`.
```

## Referências técnicas observadas
- **Conceito:** Microsoft Fluent 2 Design System — *4 px Base Grid & Spatial Rhythm* — vitrine *jackluos*.
