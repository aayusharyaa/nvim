# nvim
`.config` files for my NeoVim setup

## Updates

- **VS Code (`vscode-neovim`) integration**: Added a `vim.g.vscode` guard in `init.lua` so VS Code loads only core motions/options without conflicting UI, LSP, scrolling, or linter plugins.
- **Interactive Vim trainers**: Added [vim-be-good](https://github.com/ThePrimeagen/vim-be-good) (`:VimBeGood`) and [precognition.nvim](https://github.com/tris203/precognition.nvim) (`:Precognition toggle`) for terminal Neovim.
- **Fixed Python "missing library stubs" spam**: Removed duplicate unconfigured `mypy` from `nvim-lint` (type-checking is handled by `pylsp_mypy` with `--ignore-missing-imports`).
- **Markdown rendering**: [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) ~[markview.nvim](https://github.com/OXY2DEV/markview.nvim)~
  - Note: LaTeX rendering only works if you have latex parsing and `pylatexenc` installed. On MacOS I did `brew install --cask mactex` and `pip install pylatexenc` to make it work.


## Terminal Config

Terminal: iTerm2

Theme: [powerlevel10k](https://github.com/romkatv/powerlevel10k) with [OhMyZsh!](https://ohmyz.sh/)

ColorScheme: [OneHalfDark](https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/schemes/OneHalfDark.itermcolors)

Font: [Hack Nerd Font Mono](https://www.nerdfonts.com/font-downloads)

## Notes
- `image.nvim` (`lua/plugins/image.lua`) is disabled by default because its `kitty` backend requires a Kitty-graphics-protocol terminal (such as `kitty` or `ghostty`) rather than iTerm2.

## Credits and Thanks

- [AstroNVim](https://astronvim.com/): The distribution that this config builds on.
- [kabinspace](https://github.com/kabinspace/AstroNvim_user/) for making his `.config` files public: I derived some things from him :).
