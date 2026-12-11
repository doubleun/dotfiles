# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## Spell checking

Cspell runs through `nvim-lint` for all filetypes. The linter explicitly loads
`cspell.json` from the Neovim config directory, so its `words` whitelist applies
outside this directory too. Add accepted words there, then trigger linting in the
affected buffer by saving it or leaving insert mode.
