# Experiments with Google Acid-Lime Pill & Vertical Timeline Scrubber (Cápsula Gigante `#daef68` + Scrubber Vertical de Anos)

**Inspiração:** `https://experiments.withgoogle.com` (modal de arquivo histórico `#splash-container` + `#range-slider`)  
**Tags:** `timeline`, `slider`, `scrubber`, `modal`, `brutalista`, `acid-lime`, `monospace`, `arquivo`, `google`

## Quando usar
- Linhas do tempo interativas (histórico de empresa, evolução de projetos por ano, antes/depois cronológico, retrospectivas ou arquivos de portfólio)
- Modais de destaque, banners de campanha ou seções hero/callout que buscam contraste editorial ácido (`#daef68` + `#000000`)

## Por que funciona (regras técnicas chave)
- **Geometria de Pílula Monumental (`border-radius: 700px`):** um container largo (`~1024px`) em verde-lima ácido (`#daef68`) com tinta preta pura (`#000000`) dividido em 3 zonas (`45%` manifesto editorial | `10%` eixo vertical | `45%` slide dinâmico do ano selecionado).
- **Scrubber Vertical Hairline com Compensação Exata do Thumb:**
  - Um `<input type="range">` nativo (acessível por `ArrowUp`/`ArrowDown` e arraste) é rotacionado `90deg` sobre um trilho hairline de `1px` preto com marcação perpendicular de início (`1×15px`) e seta inferior.
  - Em cima do thumb (`20×20px`), flutua um disco preto sólido de `50×50px` contra-rotacionado (`-90deg` / `270deg`) exibindo o ano em fonte monoespaçada `#daef68` (`11px–12px`) sempre em pé!
  - **Fórmula anti-desvio do input range:** como o navegador alinha o thumb pela borda interna em `0%` (`+10px`) e `100%` (`-10px`), a posição do disco usa `calc(${pct}% + ${10 - 0.2 * pct}px)`, mantendo o círculo de `50px` cravado no centro matemático do thumb do início ao fim!

## Prompt pronto

```text
Crie um componente interativo de linha do tempo "Acid-Lime Monumental Pill & Vertical Counter-Rotated Timeline Scrubber" inspirado no arquivo histórico do site experiments.withgoogle.com:

- Container principal em formato de cápsula gigante (`max-width: 1040px; border-radius: 700px; background: #daef68; color: #000000; padding: 56px 72px`), dividido no desktop em 3 colunas (`45%` título display uppercase + texto | `10%` scrubber vertical central | `45%` card/preview do ano ativo).
- Na coluna central (`height: 275px`), monte um scrubber vertical acessível:
  - Rotacione um `<input type="range">` (`90deg`) com trilho hairline de `1px` preto (`#000`), tick perpendicular de `15px` no topo e seta minimalista na base.
  - Posicione sobre o thumb (`20px`) um badge circular preto sólido (`50px × 50px`, `background: #000; color: #daef68; font-family: monospace; font-size: 12px; pointer-events: none`) contra-rotacionado `-90deg` para manter o número do ano perfeitamente na horizontal.
  - Aplique compensação matemática de raio do thumb: `pct = ((val - min) / (max - min)) * 100` e `offsetPx = 10 - 0.2 * pct`, posicionando o badge em `left: calc(${pct}% + ${offsetPx}px)`.
- Ao arrastar ou usar as setas do teclado, troque instantaneamente o projeto/marco exibido na coluna da direita com transição seca e limpa.
```

## Referências técnicas observadas
- **Site original:** `https://experiments.withgoogle.com` (`#splash-container`, `.range-wrap`, `#range-value`, `/static/css/style.css`).
