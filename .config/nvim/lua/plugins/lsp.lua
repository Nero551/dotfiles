

return {
 {
      'neovim/nvim-lspconfig',
    dependencies = {
	'williamboman/mason.nvim',
	'williamboman/mason-lspconfig.nvim',
	'hrsh7th/nvim-cmp',
	'hrsh7th/cmp-buffer',
	'hrsh7th/cmp-path',
	'saadparwaiz1/cmp_luasnip',
	'hrsh7th/cmp-nvim-lsp',
	'hrsh7th/cmp-nvim-lua',
	'L3MON4D3/LuaSnip',
	'rafamadriz/friendly-snippets'
	
    },
    config = function()
     require('mason').setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls"},
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup()
          end,
        },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        end,
      })
    end,
  },
}
