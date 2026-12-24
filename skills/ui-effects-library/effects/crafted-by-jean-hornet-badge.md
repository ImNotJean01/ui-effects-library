# Crafted by Jean — Selo de Assinatura Pessoal (Hornet + Fio de Seda Animado)

**Tags:** `assinatura`, `footer`, `maker-badge`, `micro-interação`, `svg-draw`, `hornet`, `marca-pessoal`

**Resumo:** Pílula discreta de assinatura autoral (`Crafted by Jean` → `@ImNotJean01`) para rodapés de sites, landing pages e apps, trazendo um medalhão escuro com a máscara inclinada da Hornet (Hollow Knight / Silksong), agulha prateada e um fio de seda carmesim (`#FF2A33`) que se desenha ao vivo via `stroke-dashoffset` no hover.

---

## Quando usar

- No canto inferior direito de rodapés (`<footer>`) de landing pages, portfólios, aplicações web e projetos autorais ou em collab do Jean.
- Funciona tanto em rodapés **claros** quanto **escuros**, pois o ícone vive dentro de um medalhão circular escuro (`#14141A`) que preserva 100% do contraste da máscara branca + linha carmesim.

---

## Por que funciona

- **Silhueta icônica em escala micro (`24px`):** Usa espessura calibrada (`stroke-width="2.8"–"3"`) e máscara preenchida em `#14141A` para ocultar naturalmente o arco traseiro do fio de seda, mantendo leitura limpa mesmo em `20px–24px`.
- **Micro-interação com personalidade:** Em repouso é sóbrio e elegante; no `:hover`, o medalhão inclina `-6deg`, acende um anel carmesim sutil (`ring-[#ff2a33]/70`) e dispara `silkDraw` (`stroke-dashoffset: 90 -> 0` com `cubic-bezier(0.22, 1, 0.36, 1)`), desenhando o fio de seda ao redor da agulha.
- **Acessível:** Respeita `prefers-reduced-motion: reduce` desativando rotação, escala e animação de traço.
- **O que evitar:** Não remover o fundo escuro do medalhão em temas claros (a máscara branca sumiria) e não adicionar textos circulares dentro do ícone em tamanhos menores que `48px`.

---

## Prompt pronto

```text
Adicione no canto inferior direito do rodapé o selo autoral "Crafted by Jean" linkando para https://github.com/ImNotJean01 em nova aba. Use uma pílula discreta (text-xs, rounded-full) com um medalhão circular escuro (24px, #14141a, borda sutil) contendo o SVG vetorial da Hornet inclinada (máscara branca com olhos amendoados, agulha diagonal prateada com argola na ponta e fio de seda vermelho #FF2A33 envolvendo por trás e pela frente). No hover do link, incline o medalhão em -6deg com leve glow vermelho e anime o traço do fio de seda com stroke-dasharray: 90 e stroke-dashoffset indo de 90 para 0 em 0.65s cubic-bezier(0.22, 1, 0.36, 1), respeitando prefers-reduced-motion.
```

---

## Referências / Código Base (SVG + CSS)

Implementado originalmente em `Duxzin` (`src/components/JeanSignatureBadge.vue` e `public/jean-logo.svg`):

```html
<a
  href="https://github.com/ImNotJean01"
  target="_blank"
  rel="noopener noreferrer"
  aria-label="Crafted by Jean (@ImNotJean01 no GitHub)"
  class="jean-badge group inline-flex items-center gap-1.5 rounded-full px-2.5 py-1 text-xs transition-colors"
>
  <span
    class="inline-flex size-6 shrink-0 items-center justify-center rounded-full bg-[#14141a] ring-1 ring-neutral-700/60 transition-all duration-200 group-hover:scale-110 group-hover:-rotate-6 group-hover:ring-[#ff2a33]/70 group-hover:shadow-[0_0_12px_-2px_rgba(255,42,51,0.55)]"
  >
    <svg viewBox="0 0 64 64" fill="none" aria-hidden="true" class="size-[1.3rem] overflow-visible">
      <path
        class="silk-thread"
        d="M9.5 50.5C6.8 44.2 18.2 34.8 36.2 30.8C51.8 27.4 58.6 32.6 50.8 38.6"
        stroke="#FF2A33"
        stroke-width="2.8"
        stroke-linecap="round"
      />
      <path
        d="M24.8 43.2Q23.8 48.4 20.4 52.8M32.6 43.6Q35.2 48.8 39.6 52.8"
        stroke="#FAFAFA"
        stroke-width="2.5"
        stroke-linecap="round"
      />
      <g transform="translate(33 26) rotate(16) translate(-32 -26)">
        <path
          d="M23.5 6.5C17.4 17.2 17.6 33.8 27.6 42.4Q32 46 36.4 42.4C46.4 33.8 46.6 17.2 40.5 6.5C38.8 16.2 36.8 25.4 32 25.4C27.2 25.4 25.2 16.2 23.5 6.5Z"
          fill="#14141A"
          stroke="#FAFAFA"
          stroke-width="3"
          stroke-linejoin="round"
          stroke-linecap="round"
        />
        <path d="M23.6 31.6C25.9 31.2 28.9 34.3 29.4 38.4C26.6 38.3 23.9 35.4 23.6 31.6Z" fill="#FAFAFA" />
        <path d="M40.4 31.6C38.1 31.2 35.1 34.3 34.6 38.4C37.4 38.3 40.1 35.4 40.4 31.6Z" fill="#FAFAFA" />
      </g>
      <path
        class="silk-thread"
        d="M9.5 50.5C11.6 55 20.4 53.6 29.8 49.8"
        stroke="#FF2A33"
        stroke-width="2.8"
        stroke-linecap="round"
      />
      <path
        class="silk-tail"
        d="M50 40.4C53.8 43.8 46.6 48.8 51.8 52.8"
        stroke="#FF2A33"
        stroke-width="2.8"
        stroke-linecap="round"
      />
      <path
        d="M17.5 55.8L44.8 39.6L46.3 42.5L17.5 55.8Z"
        fill="#E4E4E7"
        stroke="#14141A"
        stroke-width="1.1"
        stroke-linejoin="round"
      />
      <circle cx="48.6" cy="39.4" r="2.9" fill="#14141A" stroke="#E4E4E7" stroke-width="2.3" />
    </svg>
  </span>
  <span>Crafted by <strong class="font-semibold">Jean</strong></span>
</a>
```

```css
.silk-thread,
.silk-tail {
  stroke-dasharray: 90;
  stroke-dashoffset: 0;
}
.jean-badge:hover .silk-thread {
  animation: silkDraw 0.65s cubic-bezier(0.22, 1, 0.36, 1);
}
.jean-badge:hover .silk-tail {
  animation: silkDraw 0.65s 0.08s cubic-bezier(0.22, 1, 0.36, 1) both;
}
@keyframes silkDraw {
  0% { stroke-dashoffset: 90; }
  100% { stroke-dashoffset: 0; }
}
```
