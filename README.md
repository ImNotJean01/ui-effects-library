# Biblioteca de Efeitos UI (`ui-effects-library`)

Coleção curada de **33 blueprints de efeitos visuais, micro-interações, layouts adaptativos e padrões de Design Systems** (Apple HIG, Google Material 3, Microsoft Fluent 2, IBM Carbon, Atlassian DS, Ant Design, DeepMind, Google Labs, Jules e autorais) com **Catálogo Visual interativo** e **Plugin pronto para o Antigravity**.

## 🌐 Catálogo Visual Online (Mini-Demos + Copiar Prompt)

Acesse direto pelo navegador — sem precisar instalar nada:

👉 **https://imnotjean01.github.io/ui-effects-library/**

- Interaja com as mini-demos ao vivo.
- Filtre por nome, design system ou tag.
- Clique em **📋 Copiar Prompt** em qualquer card para copiar o prompt técnico pronto.

---

## 🧩 Instalar como Plugin no Antigravity

Clone este repositório diretamente na pasta de plugins do Antigravity:

### Windows (PowerShell)
```powershell
git clone https://github.com/ImNotJean01/ui-effects-library.git "$env:USERPROFILE\.gemini\config\plugins\ui-effects-library"
```

### macOS / Linux
```bash
git clone https://github.com/ImNotJean01/ui-effects-library.git ~/.gemini/config/plugins/ui-effects-library
```

Depois, abra **Customizations → Plugins** no Antigravity (ou reinicie o app) para ativar **Biblioteca de Efeitos UI**.

---

## 🔄 Atualizar com novos efeitos

Sempre que novos efeitos forem adicionados à biblioteca, basta puxar as atualizações:

### Windows (PowerShell)
```powershell
git -C "$env:USERPROFILE\.gemini\config\plugins\ui-effects-library" pull
```

### macOS / Linux
```bash
git -C ~/.gemini/config/plugins/ui-effects-library pull
```

---

## 📁 Estrutura

```text
ui-effects-library/
├── plugin.json                                      # Manifesto do plugin Antigravity
├── index.html                                       # Redireciona para o catálogo no GitHub Pages
├── rules/AGENTS.md                                  # Regras de sugestão proativa e curadoria
└── skills/ui-effects-library/
    ├── SKILL.md                                     # Instruções da skill
    ├── catalogo-visual.html                         # Telinha visual interativa (HTML/CSS/JS puro)
    └── effects/                                     # 33 blueprints em Markdown com prompts prontos
```
