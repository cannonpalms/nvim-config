-- astrocommunity's rust pack copies `vim.lsp.config["rust_analyzer"]` into rustaceanvim before
-- astrolsp has applied it, so neither `cmd` nor `settings` set in astrolsp.lua reach rust-analyzer.
-- ra-multiplex also rejects the empty settings table that results, since nvim encodes it as `[]`.
---@type LazySpec
return {
  "mrcjkb/rustaceanvim",
  opts = {
    -- Autoloading compiles and links every debuggable target in the file on each attach.
    -- `:RustLsp debuggables` still works on demand.
    dap = { autoload_configurations = false },
    server = {
      cmd = { vim.fn.expand "~/.cargo/bin/ra-multiplex" },
      default_settings = {
        ["rust-analyzer"] = {
          -- check = {
          --   command = "check",
          -- },
          diagnostics = {
            enable = true,
            disabled = {
              "unlinked-file",
            },
            styleLints = {
              enabled = true,
            },
          },
          inlayHints = {
            closureReturnTypeHints = {
              enable = "with_block",
            },
            -- expressionAdjustmentHints = {
            --   enable = "always",
            -- },
            maxLength = 45,
          },
          references = {
            excludeImports = true,
            excludeTests = true,
          },
        },
      },
    },
  },
}
