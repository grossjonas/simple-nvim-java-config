# simple-nvim-java-config

Minimale Neovim-Config für eine Java-IDE im Terminal — mit [nvim-java](https://github.com/nvim-java/nvim-java) und Neovims eingebautem Package-Manager `vim.pack`. Kein lazy.nvim, keine Distribution nötig.

## Requirements

- Neovim **0.11.5+** (mit `vim.pack` und `vim.lsp.enable`)
- Ein JDK auf dem System (z. B. Temurin/OpenJDK 17 oder 21)

## Installation

```sh
git clone https://github.com/grossjonas/simple-nvim-java-config ~/.config/nvim
```

Beim ersten Start lädt `vim.pack` die Plugins automatisch herunter. Danach:

```sh
cd ~/projekte/mein-java-projekt
nvim
```

Im Java-Projektordner startet `jdtls` automatisch; Completion, Diagnostics, Formatting und Refactoring stehen dann zur Verfügung.

## Keybindings

Leader ist `<Space>`.

| Keybinding | Aktion |
|---|---|
| `<leader>jr` | Main-Class ausführen (`JavaRunnerRunMain`) |
| `<leader>jt` | Tests der aktuellen Klasse ausführen |
| `<leader>jT` | Tests der aktuellen Klasse debuggen |
| `<leader>jb` | Breakpoint setzen/löschen |
| `<leader>jdc` | Debugging starten/fortsetzen |

## Weitere nützliche Commands

- `:JavaTestRunAllTests` / `:JavaTestDebugAllTests` — alle Tests im Workspace
- `:JavaTestViewLastReport` — letzten Testbericht öffnen
- `:JavaProfile` — Run/Debug-Profile verwalten
- `:JavaSettingsChangeRuntime` — JDK-Version für das Projekt wechseln
- `:JavaRefactorExtractMethod` u. a. — Refactoring
- `:JavaDapConfig` — Debug-Konfiguration neu generieren

## Hinweis

Die Plugin-Version von `spring-boot.nvim` ist wie im [Installationsbeispiel der nvim-java-README](https://github.com/nvim-java/nvim-java#how-to-install) auf einen Commit gepinnt. Für Updates die Pins in `init.lua` anzupassen oder zu entfernen.
