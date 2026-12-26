# nvim
`.config` files for my NeoVim setup

> As of late 2026, I use Neovim inside VS Code via [`vscode-neovim`](https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim) (fast-path guarded by `vim.g.vscode` in `init.lua`).

| Editor | Dashboard |
| :---: | :---: |
| ![Neovim Python Editor](docs/editor.png) | ![AstroNvim Figlet Dashboard](docs/dashboard.png) |

## Terminal Config

| Component | Choice |
| :--- | :--- |
| **Terminal** | iTerm2 |
| **Prompt / Theme** | [powerlevel10k](https://github.com/romkatv/powerlevel10k) with [Oh My Zsh](https://ohmyz.sh/) |
| **Color Scheme** | [OneHalfDark](https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/schemes/OneHalfDark.itermcolors) |
| **Font** | [Hack Nerd Font Mono](https://www.nerdfonts.com/font-downloads) |

## Updates

- **VS Code (`vscode-neovim`) integration**: Added a `vim.g.vscode` guard in `init.lua` so VS Code loads only core motions/options without conflicting UI, LSP, scrolling, or linter plugins.
- **Interactive Vim trainers**: Added [vim-be-good](https://github.com/ThePrimeagen/vim-be-good) (`:VimBeGood`) and [precognition.nvim](https://github.com/tris203/precognition.nvim) (`:Precognition toggle`) for terminal Neovim.
- **Fixed Python "missing library stubs" spam**: Removed duplicate unconfigured `mypy` from `nvim-lint` (type-checking is handled by `pylsp_mypy` with `--ignore-missing-imports`).
- **Auto-rooter & Telescope speedups**: Enabled `astrocore` auto-rooter, native `fzf` sorting, `ripgrep` filtering, and 1 MB preview cap.
- **Custom dashboard**: Uses a custom figlet ASCII splash screen via `alpha-nvim` (`lua/plugins/user.lua`).
- **Markdown rendering**: [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) ~[markview.nvim](https://github.com/OXY2DEV/markview.nvim)~
  - Note: LaTeX rendering only works if you have latex parsing and `pylatexenc` installed. On macOS I did `brew install --cask mactex` and `pip install pylatexenc` to make it work.

## Credits and Thanks

- [AstroNVim](https://astronvim.com/): The distribution that this config builds on.
- [kabinspace](https://github.com/kabinspace/AstroNvim_user/): Used his public AstroNvim repository as the starting point for this config before adding my modifications.
