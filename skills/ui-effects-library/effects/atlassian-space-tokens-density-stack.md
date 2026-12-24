# Atlassian Space Tokens Density Stack & Pill Toggle (Pilha de Cards com Tokens de Densidade + Switch Pílula Deslizante)

**Inspiração:** Atlassian Design System (`Space tokens` — `space.100` / `space.200`) — vitrine *jackluos*  
**Tags:** `space-tokens`, `density`, `cards`, `list`, `segmented-control`, `toggle`, `micro-interacao`, `dark-mode`, `atlassian`

**Resumo:** Pilha vertical de 3 cards escuros de lista (com miniatura líquida, título, artista, duração e indicador de reprodução ativa com barrinhas animadas) controlada por um *segmented toggle* pílula (`space.100` ↔ `space.200`) cujo indicador branco desliza suavemente enquanto altera em tempo real o `gap` vertical da lista via CSS Custom Property.

## Quando usar
- Listas de tarefas, playlists, tabelas compactáveis, inboxes, notificações e painéis SaaS que oferecem controle de densidade ("Compacto" vs "Confortável") ao usuário
- Qualquer componente de troca de modo binário ou ternário que precise de um *segmented pill* com indicador deslizante suave

## Por que funciona (regras técnicas chave)
1. **Desacoplamento por token semântico (`--ds-space`):** A lista usa `display: flex; flex-direction: column; gap: var(--ds-space); transition: gap 360ms cubic-bezier(0.22, 1, 0.36, 1);`. Alternar entre `space.100` (`8px`) e `space.200` (`16px`) muda um único token — zero recálculo de margens individuais nos filhos.
2. **Hierarquia silenciosa nos cards:** Superfície `#191a1f` com borda `1px solid rgba(255,255,255,0.07)`, miniatura quadrada `48px × 48px` (`border-radius: 10px`), título branco semi-bold, subtítulo cinza `#8e929c`, duração alinhada à direita em `font-variant-numeric: tabular-nums` e ícone de estado (triângulo Play ou 3 barrinhas de áudio animadas no item ativo).
3. **Segmented Toggle com indicador deslizante:** Em vez de pintar o botão clicado diretamente, um elemento `.thumb` absoluto (`background: #ffffff; border-radius: 999px`) desliza por `transform: translateX(0% | 100%)` em `320ms cubic-bezier(0.22, 1, 0.36, 1)`, enquanto o texto dos botões alterna cor (`#0d0d0d` ativo vs `#8a8f98` inativo).
4. **O que evitar:** Não usar `margin-bottom` manual nos cards (use `gap` no container flex) e nunca esquecer `font-variant-numeric: tabular-nums` nos tempos/números alinhados verticalmente.

## Prompt pronto

```text
Crie uma lista de cards com controle de densidade por tokens inspirada em "Atlassian / Space tokens" em fundo escuro (#0D0D0D):

1. Pilha de 3 Cards de Lista:
   - Container flex-column com `gap: var(--ds-space, 8px)` e `transition: gap 360ms cubic-bezier(0.22, 1, 0.36, 1)`.
   - Cada card (`background: #18191e`, `border: 1px solid rgba(255,255,255,0.08)`, `border-radius: 16px`, `padding: 12px 16px`) exibe: miniatura artística quadrada `48px` (`border-radius: 10px`), título branco + subtítulo cinza, duração com `tabular-nums` e ícone de Play (ou 3 barras de equalizador animadas na cor azul/roxa no item em reprodução).
2. Segmented Pill Toggle (`space.100` / `space.200`):
   - Cápsula escura (`background: #14151a`, `border: 1px solid rgba(255,255,255,0.1)`, `border-radius: 999px`, `padding: 4px`, `position: relative`) com 2 botões de largura igual.
   - Um indicador branco (`.pill-thumb`, `border-radius: 999px`) desliza suavemente com `transform: translateX()` entre `space.100` (`--ds-space: 8px`) e `space.200` (`--ds-space: 16px`), atualizando a cor do texto ativo para `#0d0d0d`.
```

## Referências técnicas observadas
- **Conceito:** Atlassian Design System — *Spacing Tokens (`space.100` = 8px, `space.200` = 16px)* — vitrine *jackluos*.
