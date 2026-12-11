--- Get project name from current working directory
-- local project_name = vim.fn.fnamemodify(vim.loop.cwd(), ":t")

return {
  "stevearc/conform.nvim",
  opts = function()
    -- Helper function to conditionally choose the formatter chain
    local function js_ts_formatter(bufnr)
      local oxfmt_config =
        vim.fs.find({ ".oxfmtrc.json" }, { path = vim.api.nvim_buf_get_name(bufnr), upward = true })[1]

      if oxfmt_config then
        return { "oxfmt" }
      else
        return { "prettierd", "prettier", stop_after_first = true }
      end
    end

    return {
      formatters_by_ft = {
        lua = { "stylua" },
        fish = { "fish_indent" },
        sh = { "shfmt" },
        rust = { "rustfmt" },
        -- Test using oxfmt then fallback to prettierd then prettier for JS/TS files
        javascript = js_ts_formatter,
        typescript = js_ts_formatter,
        javascriptreact = js_ts_formatter,
        typescriptreact = js_ts_formatter,

        -- javascript = { "eslint", "prettier" },
        -- typescript = { "eslint", "prettier" },
        -- javascriptreact = { "eslint", "prettier" },
        -- typescriptreact = { "eslint", "prettier" },

        -- -- if project is `skinx-webiste` then disable prettier
        -- javascript = project_name == "skinx-website" and { "injected" } or { "prettier" },
        -- typescript = project_name == "skinx-website" and { "injected" } or { "prettier" },
        -- javascriptreact = project_name == "skinx-website" and { "injected" } or { "prettier" },
        -- typescriptreact = project_name == "skinx-website" and { "injected" } or { "prettier" },
      },
      -- TODO: SEEMS TO NOT BE NEEDED
      -- formatters = {
      --   injected = { options = { ignore_errors = true } },
      --
      --   eslint = {
      --     command = "eslint",
      --     args = { "--fix" },
      --     condition = function(ctx)
      --       return vim.fs.find({ ".eslintrc", ".eslintrc.json", ".eslintrc.js" }, { path = ctx.filename, upward = true })[1]
      --         ~= nil
      --     end,
      --   },
      -- },
    }
  end,
}
