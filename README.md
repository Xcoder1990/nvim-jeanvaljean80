# Neovim-Config für JeanValJean80

Neovim-Config für die 15-Minuten-Challenge im Stream.
Sprachen: C, C++, C# (inkl. Razor/Blazor), JavaScript, TypeScript (inkl. React).
KI-Vorschläge wie in IntelliJ über [cursortab](https://github.com/cursortab/cursortab.nvim) + omlx.

Bewusst **nicht** enthalten: Debugger, Formatter, Build-Tools. Gebaut wird im Terminal.

![Neovim mit neo-tree und einer C#-Datei aus einem Blazor-Projekt](assets/screenshot.png)

## Voraussetzungen

- macOS auf Apple Silicon (omlx braucht MLX)
- Neovim 0.13
- Homebrew, Xcode Command Line Tools (`xcode-select --install`)
- omlx läuft lokal mit dem Modell `zeta-2.1-oQ8e`

## Was gebraucht wird

| Wofür | brew-Paket |
|---|---|
| Dateien und Text suchen (fzf-lua) | `fzf`, `ripgrep`, `fd` |
| Treesitter-Parser bauen | `tree-sitter-cli` |
| C / C++ (clangd) | `llvm` |
| C# und Razor (.NET SDK) | `dotnet` (+ HTML-Server aus `vscode-langservers-extracted`) |
| JavaScript / TypeScript / React | `node`, `vtsls`, `vscode-langservers-extracted` |
| cursortab-Server bauen | `go` |
| Icons im Terminal | `font-jetbrains-mono-nerd-font` (Cask) |

## Installation

```sh
# 1. Config an ihren Platz (eine vorhandene Config vorher sichern)
mv ~/.config/nvim ~/.config/nvim.bak   # nur falls vorhanden
git clone <repo-url> ~/.config/nvim

# 2. Tools über brew
brew install fzf ripgrep fd tree-sitter-cli llvm dotnet node vtsls vscode-langservers-extracted go
brew install --cask font-jetbrains-mono-nerd-font   # danach im Terminal als Schrift einstellen

# 3. C#-Sprachserver (läuft über das dotnet aus brew, mindestens 5.12)
dotnet tool install -g roslyn-language-server --prerelease

# 4. omlx-Key in ~/.zshenv (NIE ins Repo, NIE im Stream zeigen)
echo 'export OMLX_API_KEY="..."' >> ~/.zshenv
# Nur nötig, wenn omlx nicht auf http://127.0.0.1:8000 läuft:
echo 'export OMLX_URL="http://host:port"' >> ~/.zshenv
```

Beim ersten Start lädt Neovim alle Plugins, baut den cursortab-Server und
kompiliert die Treesitter-Parser. Danach Neovim einmal neu starten.

> **Kein `:checkhealth` im Stream.** Die Ausgabe zeigt Pfade mit dem
> macOS-Benutzernamen, Projektordner und bei cursortab die Geräte-ID.
> Ob die KI-Vorschläge laufen, sieht man auch so: beim Tippen erscheint
> grauer Vorschlagstext.

## Tasten

Leader ist `<Space>`. Nach `<Space>` zeigt which-key alle Möglichkeiten.

| Taste | Aktion |
|---|---|
| `<Tab>` / `<S-Tab>` | KI-Vorschlag übernehmen / teilweise übernehmen |
| `<C-n>` / `<C-p>` | Completion-Menü: nächster / vorheriger Eintrag |
| `<C-y>` | Completion-Eintrag übernehmen |
| `<C-e>` | Completion-Menü schließen |
| `<C-Space>` | Completion-Menü von Hand öffnen |
| `U` | Redo (statt `<C-r>`) |
| `<Space><Space>` | Dateien suchen |
| `<Space>/` | Im Projekt suchen (grep) |
| `<Space>,` | Offene Buffer |
| `<Space>fr` | Letzte Suche fortsetzen |
| `<Space>E` | Dateibaum |
| `K` | Doku zum Symbol |
| `<C-]>` / `grr` / `gri` | Definition / Referenzen / Implementierung |
| `grn` | Umbenennen |
| `<Space>ca` | Code Actions |
| `]d` / `[d` | Nächste / vorige Diagnose |
| `<Space>lt` | Diagnosen an/aus |
| `<Space>lx` | Diagnosen als Liste |
| `<Space>ti` | Inlay Hints an/aus |
| `<Space>w` / `<Space>q` | Speichern / Fenster schließen |
| `<Space>sv` / `<Space>sh` | Fenster vertikal / horizontal teilen |
| `<C-h/j/k/l>` | Fenster links / unten / oben / rechts |
| `<Space>y` / `<Space>Y` | In die System-Zwischenablage kopieren / Zeile kopieren |
| `<Space>p` (Visual) | Einfügen, ohne das Register zu überschreiben |
| `<C-j>` / `<C-k>` (Visual) | Markierte Zeilen nach unten / oben verschieben |
| `Q` / `<Esc>` | Multicursor setzen / alle entfernen (auch Suchmarkierung) |

## Aufbau

```
init.lua
lua/config/       Optionen, Keymaps, Autocmds
lua/plugins/
  agent/          cursortab (omlx)
  ui/             Theme, Statusline, which-key, Einrückungslinien
  lang/           LSP, Treesitter, Completion, Diagnosen, Autopairs
  navigation/     fzf-lua, neo-tree
```

Plugins verwaltet das eingebaute `vim.pack`, aktualisieren mit `:packupdate`.
Die Datei `nvim-pack-lock.json` hält die genauen Plugin-Versionen fest und
gehört mit ins Repo – so läuft bei allen dieselbe Version.
