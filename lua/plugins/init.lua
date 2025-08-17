return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  { import = "nvchad.blink.lazyspec" },

  {
  	"nvim-treesitter/nvim-treesitter",
  	opts = {
  		ensure_installed = {
  			"vim", "lua", "vimdoc",
       "html", "css", "python",
        "tsx", "typescript", "rust",
        "javascript", "markdown", "markdown_inline"
  		},
   	},
   },

    {
      'ggml-org/llama.vim',
      lazy = false,
      config = function()
        vim.g.llama_config = {
          endpoint = "http://192.168.4.238:8080/infill",
          n_prefix = 64,
          n_suffix = 64,
          n_predict = 128,
          stop_strings = { "\n\n", "\n#", "\n//", "\n/*", "\n*" },
          t_max_prompt_ms = 5000,
          t_max_predict_ms = 5000,
          show_info = 1,
          auto_fim = true,
          max_line_suffix = 100,
          max_cache_keys = 64,
          ring_n_chunks = 32,
          ring_chunk_size = 32,
          ring_scope = 16,
          ring_update_ms = 1000,
          keymap_trigger = "<C-F>",
          keymap_accept_full = "<Tab>",
          keymap_accept_line = "<S-Tab>",
          keymap_accept_word = "<C-B>",
        }
        vim.cmd [[
          highlight default llama_hl_hint guifg=#ff772f ctermfg=202
          highlight default llama_hl_info guifg=#77ff2f ctermfg=119
          set expandtab
        ]]
      end
    }

}


