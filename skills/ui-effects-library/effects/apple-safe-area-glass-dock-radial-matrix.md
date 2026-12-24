# Apple Safe Area Glass Dock & Radial Dot-Matrix Spotlight (Dock de Vidro Flutuante + Safe Area + Matriz de Pontos no Hover)

**Inspiração:** Apple HIG (`Safe Area` + Liquid/Frosted Glass Dock) — vitrine *jackluos*  
**Tags:** `navbar`, `dock`, `glassmorphism`, `safe-area`, `ios`, `hover`, `dot-matrix`, `spotlight`, `dark-mode`, `apple`

**Resumo:** Barra de navegação flutuante em formato pílula de vidro fosco (`backdrop-filter: blur(24px) saturate(180%)`) posicionada com respiro calculado acima do indicador Home (`env(safe-area-inset-bottom)`), sobre fitas luminosas orgânicas em fundo obsidian (`#0D0D0D`), revelando no hover um **holofote radial em matriz pontilhada (halftone dot-matrix)** azul-gelo que desliza fluidamente para trás do ícone focado.

## Quando usar
- Docks flutuantes de navegação inferior em web apps mobile-first, PWAs, players de mídia e dashboards em dark mode
- Barras de ferramentas contextuais (command bars / floating toolbars) onde o hover precisa de feedback tátil luminoso sem quebrar a transparência do vidro
- Interfaces que precisam respeitar o *Safe Area* de dispositivos com gestos (iPhone, iPad, telas dobráveis) mantendo elegância visual no desktop

## Por que funciona (regras técnicas chave)
1. **Respiro real de Safe Area:** O dock nunca encosta na borda inferior da tela; usa `padding-bottom: max(20px, env(safe-area-inset-bottom))` e posiciona o Home Indicator (`120px × 4px`, `rgba(255,255,255,0.85)`, `border-radius: 999px`) com distância óptica clara abaixo da pílula.
2. **Vidro com borda especular fina:** Fundo `rgba(22, 24, 32, 0.45)`, `backdrop-filter: blur(24px) saturate(180%)`, borda `1px solid rgba(255, 255, 255, 0.14)` e `box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.16), 0 20px 50px rgba(0, 0, 0, 0.6)`.
3. **Spotlight em Matriz Pontilhada Deslizante:** Em vez de um círculo chapado no hover, um layer interno (`overflow: hidden` dentro da pílula) combina:
   - Um gradiente radial azul/branco (`radial-gradient(circle, rgba(165,216,255,0.95) 0%, rgba(79,140,255,0.45) 45%, transparent 72%)`)
   - Uma máscara de pontos regulares (`mask-image: radial-gradient(circle, #000 1.4px, transparent 1.6px); mask-size: 6px 6px`)
   - Transição suave de `transform: translateX(var(--active-x))` (`380ms cubic-bezier(0.22, 1, 0.36, 1)`) quando o cursor desliza de um ícone para o outro.
4. **O que evitar:** Não deixar o glow vazar para fora da cápsula (use `overflow: hidden` no trilho interno) e nunca usar opacidade alta demais no fundo do vidro a ponto de esconder as fitas de luz atrás.

## Prompt pronto

```text
Crie uma barra de navegação flutuante inspirada no conceito "Apple / Safe Area" em fundo escuro (#0D0D0D) com fitas luminosas suaves ao fundo:

1. Safe Area & Estrutura:
   - Centralize uma pílula horizontal de vidro fosco (height: 76px, border-radius: 999px, padding: 0 24px) contendo 4 ícones SVG minimalistas brancos igualmente espaçados (equalizador, busca, grade 2x2, sliders).
   - Abaixo da pílula (gap de 28px), inclua um Home Indicator estilo iOS (width: 112px, height: 4px, border-radius: 999px, background: rgba(255,255,255,0.82)) respeitando `padding-bottom: max(20px, env(safe-area-inset-bottom))`.
2. Vidro Fosco Especular:
   - Use `background: rgba(20, 22, 30, 0.48)`, `backdrop-filter: blur(24px) saturate(180%)`, `border: 1px solid rgba(255, 255, 255, 0.14)` e `box-shadow: inset 0 1px 0 rgba(255,255,255,0.18), 0 24px 48px rgba(0,0,0,0.55)`.
3. Holofote Radial em Matriz Pontilhada (Dot-Matrix Hover):
   - Dentro da pílula (`overflow: hidden`), crie um elemento `.dot-spotlight` (140px × 140px) que desliza suavemente para o centro X do ícone sob hover (`transition: transform 360ms cubic-bezier(0.22, 1, 0.36, 1), opacity 220ms`).
   - Aplique um brilho radial azul-elétrico/branco (`radial-gradient(circle, rgba(220,240,255,0.95) 0%, rgba(96,155,255,0.55) 42%, transparent 72%)`) recortado por uma máscara de pontos (`mask-image: radial-gradient(circle, #000 1.4px, transparent 1.6px); mask-size: 6px 6px`).
```

## Referências técnicas observadas
- **Conceito:** Apple Human Interface Guidelines — *Layout / Safe Area* + showcase interativo *jackluos*.
