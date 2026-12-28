return {
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(server)
        return server ~= "rust_analyzer"
      end, opts.ensure_installed or {})
    end,
  },
}
