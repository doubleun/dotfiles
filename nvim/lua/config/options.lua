-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.o.guifont = "Inconsolata Nerd Font Mono:h10:#e-subpixelantialias"
vim.opt.winbar = "%=%m %f"

-- vim.g.lazyvim_eslint_auto_format = true
vim.g.autoformat = true

-- vim.diagnostic.config({ virtual_lines = { current_line = true } })

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- CUSTOM_MACROS --
local esc = vim.api.nvim_replace_termcodes("<Esc>", true, true, true)

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
  callback = function()
    vim.fn.setreg("l", "yoconsole.log('" .. esc .. "pa:" .. esc .. "la, " .. esc .. "pl")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function()
    vim.keymap.set("n", "dd", function()
      local line = vim.fn.line(".")
      local qflist = vim.fn.getqflist()

      -- Remove the current line from quickfix list
      table.remove(qflist, line)

      -- Update the quickfix list
      vim.fn.setqflist(qflist, "r")

      -- Move cursor to appropriate position
      local new_line = math.min(line, #qflist)
      if new_line > 0 then
        vim.fn.cursor(new_line, 1)
      end
    end, { buffer = true, desc = "Delete quickfix entry" })
  end,
})

vim.g.lazyvim_rust_diagnostics = "rust-analyzer"

-- SSH clipboard
vim.opt.clipboard = "unnamedplus"
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
    ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
  },
}
