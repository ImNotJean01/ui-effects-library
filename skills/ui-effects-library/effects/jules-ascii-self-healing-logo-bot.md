# Jules Autonomous Self-Healing ASCII Logo & Collector Bot (Logo ASCII Viva com Robô `@` Reparador)

**Inspiração:** `https://jules.google` (componente `HeroLogo` no topo da landing page)  
**Tags:** `hero`, `logo`, `ascii`, `canvas`, `retro-futurista`, `pixel`, `autonomo`, `state-machine`, `dev-tools`, `google`

## Quando usar
- Hero sections de ferramentas de desenvolvedor, agentes autônomos de IA, CLIs, terminais, portfólios de engenharia criativa ou produtos com estética retro-tech / 8-bit editorial
- Quando você quer contar visualmente o que o produto faz ("conserta bugs / organiza o caos sozinho") sem precisar de um vídeo pesado

## Por que funciona (regras técnicas chave)
- **Storytelling por simulação autônoma (FSM em Canvas 2D):** o wordmark principal é renderizado como arte ASCII multi-linha em fonte monoespaçada (`16px Roboto Mono Variable`, cor `#784fcf` sobre fundo índigo cósmico `#1d0245`).
- **Física de ejeção + amortecimento:** a cada `~700ms`, um caractere aleatório da logo se desprende e é ejetado em ângulo aleatório (`speed ≈ 3`, damping `0.98` por frame) acendendo em magenta (`#E1308D`), ciano (`#0FD3D3`) ou ouro (`#F0C642`), deixando um ponto `.` discreto no buraco da logo.
- **Robô `@` coletor com pathfinding Manhattan:** um caractere `@` em branco-creme (`#fffbeb`) roda uma máquina de estados de 5 fases (`IDLE` → `MOVING_TO_PICKUP` → `AT_PIECE` → `MOVING_TO_SLOT` → `AT_SLOT`), caminhando célula por célula na grade (`robotMoveInterval: 4` frames) para buscar a peça caída e encaixá-la de volta no lugar exato!
- **Controle acessível:** respeita `IntersectionObserver` (pausa fora da tela) e permite tecla `p` ou `prefers-reduced-motion` para pausar a simulação mantendo a logo intacta.

## Prompt pronto

```text
Crie um componente de Hero Wordmark interativo/autônomo em Canvas 2D "Self-Healing ASCII Logo & @ Collector Bot" inspirado no HeroLogo do site jules.google:

- Renderize o nome da marca como uma matriz ASCII-art nítida (10–12 linhas de altura em fonte monoespaçada 15px–16px bold, `image-rendering: crisp-edges`) em violeta luminoso (`#784fcf`) sobre fundo escuro profundo (`#1d0245`).
- A cada ~700ms (máximo de 4–6 peças soltas simultâneas), ejete um caractere preenchido aleatório da logo para uma posição vizinha na grade com física amortecida (`velocidade inicial ~3 cells/frame`, `damping 0.98`), pintando a peça caída com uma cor vibrante (`#E1308D` magenta, `#0FD3D3` ciano ou `#F0C642` ouro) e exibindo um `.` sutil no slot vazio original.
- Adicione um agente coletor `@` (`#fffbeb`) controlado por uma máquina de estados finitos (`IDLE` -> `MOVING_TO_PICKUP` -> `AT_PIECE` -> `MOVING_TO_SLOT` -> `AT_SLOT`):
  1. Escolhe a peça caída mais antiga/próxima.
  2. Caminha célula por célula (distância Manhattan, 1 passo a cada 4 frames) até a peça, carrega-a consigo e caminha de volta ao slot original, restaurando o caractere na logo.
- Pause automaticamente o `requestAnimationFrame` quando o canvas sair da viewport (`IntersectionObserver`) ou se o usuário pressionar `p` / usar `prefers-reduced-motion`.
```

## Referências técnicas observadas
- **Site original:** `https://jules.google` (`HeroLogo.z4ZiRdeJ.js`)
- **Paleta completa do Hero:** backdrop `#1d0245`, ASCII base `#784fcf`, peças `#E1308D` / `#0FD3D3` / `#F0C642` / `#472394`, bot `@` `#fffbeb`.
