---
name: ui-effects-library
description: Biblioteca pessoal de efeitos visuais, backgrounds interativos e prompts prontos de UI, incluindo a telinha visual interativa permanente (catalogo-visual.html). Use sempre que o usuário estiver criando ou melhorando um site, landing page ou app (para sugerir efeitos salvos que combinem com o projeto) ou quando pedir para salvar, listar, abrir a telinha visual ou aplicar um efeito da sua pasta pessoal.
---

# Biblioteca de Efeitos UI

Esta skill gerencia a pasta pessoal de efeitos visuais e a **telinha visual interativa oficial** do plugin `ui-effects-library` (resolva os caminhos relativamente ao diretório deste `SKILL.md`, normalmente em `~/.gemini/config/plugins/ui-effects-library/skills/ui-effects-library/` ou `%USERPROFILE%\.gemini\config\plugins\ui-effects-library\skills\ui-effects-library\` no Windows):
- **Blueprints Markdown (`effects/`):** `effects/` (dentro do diretório desta skill)
- **Telinha Visual Oficial (`catalogo-visual.html`):** `catalogo-visual.html` (dentro do diretório desta skill)

## Quando usar

1. **Ao criar ou melhorar um site / landing page / app:**
   - Liste os arquivos em `effects/` e veja quais combinam com o estilo do projeto.
   - Sugira proativamente de forma natural (ex.: *"Ei, Jean, tem o efeito X salvo na sua pasta que ficaria muito bom nesse hero — quer que eu aplique?"*).
   - Só aplique se o usuário concordar ou pedir.

2. **Curadoria automática durante conversas (texto ou áudio):**
   - Sempre que, durante uma conversa, o usuário aprovar, elogiar ou polir um detalhe de design realmente marcante (ex.: scroll suave/customizado, animação de entrada, hover diferenciado, efeito de partículas, transição fluida, layout criativo), salve os melhores ("os mais fodas") automaticamente em `effects/` **e atualize a telinha visual `catalogo-visual.html`**.
   - **Filtro de qualidade:** salve apenas técnicas/efeitos com identidade visual forte e reutilizáveis — não polua a pasta com ajustes banais ou CSS genérico.

3. **Ao salvar um novo efeito (Checklist Obrigatório em 3 passos):**
   1. **Criar o arquivo `<slug-do-efeito>.md` dentro de `effects/`** seguindo o padrão:
      - **Nome, inspiração, tags e resumo curto**
      - **Quando usar** (tipos de página/seção onde brilha)
      - **Por que funciona** (regras técnicas chave e o que evitar)
      - **Prompt pronto** (bloco copiável para reproduzir o efeito)
      - **Referências / protótipos** (links do Doop, sites de inspiração ou trecho de código)
   2. **Atualizar a telinha permanente `catalogo-visual.html`:**
      - Mude `isNew: true` da leva anterior para `isNew: false` (para que apenas o que acabou de entrar fique destacado como `✨ NOVO`).
      - Adicione o novo objeto no array `EFFECTS` (`num`, `isNew: true`, `addedAt: "DD/MM/AAAA"`, `source`, `title`, `slug`, `hint`, `whatItIs`, `howItWorks`, `demoId`) e monte sua mini-demo funcional ao vivo dentro de `initAllDemos()` (usando `mountCanvas`, `mountRaf` ou DOM/CSS autocontido, sem CDNs bloqueados).
   3. **Abrir/atualizar o artefato visual na conversa atual:**
      - Escreva o conteúdo atualizado de `catalogo-visual.html` no diretório de artefatos da conversa (`<Artifact Directory Path>\biblioteca-efeitos-ui.html`) usando `write_file` com `ArtifactMetadata` (`UserFacing: true`, `RequestFeedback: false`) e envie o link clicável ao Jean para ele ver o item `✨ NOVO` direto na telinha.

4. **Quando o Jean pedir para ver a biblioteca / "o que entrou de novo":**
   - Leia `catalogo-visual.html` e publique no diretório de artefatos da conversa atual (`<Artifact Directory Path>\biblioteca-efeitos-ui.html` com `UserFacing: true`, `RequestFeedback: false`) apontando o link para ele abrir a telinha interativa na lateral.

5. **Ao aplicar um efeito salvo:**
   - Leia o arquivo `.md` correspondente em `effects/` e siga fielmente as especificações técnicas e restrições do prompt salvo.
