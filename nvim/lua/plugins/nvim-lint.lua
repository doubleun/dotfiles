return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      -- Event to trigger linters
      events = { "BufWritePost", "BufReadPost", "InsertLeave" },
      linters_by_ft = {

        ["*"] = { "cspell" },
      },
      linters = {
        cspell = {
          prepend_args = { "--config", vim.fn.stdpath("config") .. "/cspell.json" },
        },
      },
    },
  },
}
