-- NOTE: uses `--` to dynamic grep
-- EX: `\.use\( -- **/backoffice*/**` to grep only under "backoffice*"
return {
  "ibhagwan/fzf-lua",
  keys = {
    {
      "<leader><space>",
      function()
        require("fzf-lua").files({
          prompt = "Find All Files (Excluding node_modules)> ",
          cmd = [[rg --files --hidden --no-ignore --glob '!**/.git/*' --glob '!**/node_modules/*']],
        })
        -- require("telescope.builtin").find_files({
        --   find_command = {
        --     "rg",
        --     "--files",
        --     "--hidden",
        --     "--no-ignore",
        --     "--glob",
        --     "!**/.git/*",
        --     "--glob",
        --     "!**/node_modules/*",
        --   },
        --   prompt_title = "Find All Files (Excluding node_modules)",
        -- })
      end,
      desc = "Find All Files (Excluding node_modules)",
    },
    {
      "<leader>fF",
      function()
        require("fzf-lua").files({
          prompt = "Find ALL> ",
          cwd = vim.fn.getcwd(),
          cmd = [[rg --files --hidden --no-ignore --glob '!**/.git/*' --glob '!**/node_modules/*']],
        })
      end,
      desc = "Find All (CWD)",
    },
    {
      "<leader>fH",
      function()
        require("fzf-lua").files({
          prompt = "Hidden + Ignored Only> ",
          cmd = [[rg --files --hidden --no-ignore -g '.*' -g '*/.*' --glob '!**/.git/*' --glob '!**/node_modules/*']],
        })
      end,
      desc = "Find ONLY hidden + ignored files",
    },
    {
      "<leader>fC",
      function()
        require("fzf-lua").files({
          prompt = "Find .env Files> ",
          cwd = vim.fn.getcwd(),
          cmd = [[rg --files --hidden -g '**/.env*']],
        })
        -- require("telescope.builtin").find_files({
        --   prompt_title = "Find .env Files",
        --   cwd = vim.fn.getcwd(),
        --   hidden = true,
        --   find_command = { "rg", "--files", "--hidden", "-g", "**/.env*" },
        -- })
      end,
      desc = "Find .env Files",
    },
    { "<leader>/", require("fzf-lua").live_grep_glob, desc = "Rg" },
    {
      "<leader>sS",
      function()
        require("fzf-lua").live_grep_glob({
          prompt = "Search (exclude *.spec*)> ",
          cmd = "rg --column --line-number --no-heading --color=always --smart-case --hidden --glob '!**/.git/*' --glob '!**/node_modules/*' --glob '!*.spec*'",
        })
      end,
      desc = "Search (exclude .spec)",
    },
  },
}
