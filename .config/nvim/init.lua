vim.cmd.colorscheme("github_light_high_contrast")
vim.opt.cursorline = true      -- Habilita el resaltado de la línea actual
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#ffffff" })
vim.api.nvim_set_hl(0, 'CursorLineNr', { bg = "#d9bdb9" ,fg = '#050503'})
--abriendo un servidor / el servidor se cierra automaticamente al cerrar neovim
vim.fn.serverstart("/tmp/nvim-server")
-- Carga de módulos personalizados (asegúrate de que existan en lua/)
require('buscar')
require('toggle')
require('fzfConf')
require('neotree')
require('sqlServer')
require('lspx')
require("treesitter")
require("numera_relativa")
require("flashx")
require('basicSetup')
-- Configuración de plugins con packer
require('packer').startup(function(use)
  use 'wbthomason/packer.nvim'     -- Packer se gestiona a sí mismo
    use({
  "folke/flash.nvim",
  config = function()
    require("flash").setup({
      mappings = false, -- Desactiva mapeos globales
      modes = {
        char = {
          enabled = false, -- Esto evita que 't', 'f', etc. activen flash
        },
      },
    })
  end,
})

use 'projekt0n/github-nvim-theme'
use{
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  lazy = false,
}
use {
  "nvim-treesitter/nvim-treesitter-context",
  config = function()
    require("treesitter-context").setup{}
  end
}
use({
  "L3MON4D3/LuaSnip", -- motor de snippets moderno
  requires = { "rafamadriz/friendly-snippets" }, -- colección gigante de snippets
  config = function()
    -- Carga los snippets estilo VSCode (como los de HTML)
    require("luasnip.loaders.from_vscode").lazy_load()
  end,
})

use {
  'williamboman/mason.nvim'
}

use {
  "SmiteshP/nvim-navic",
}
-- Autocompletado
use 'saadparwaiz1/cmp_luasnip'
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-buffer'
  -- Indentación visual
  use {
    "lukas-reineke/indent-blankline.nvim",
    config = function()
      require("ibl").setup({
        indent = { char = "│" },
        scope = { enabled = false },
        exclude = {
          filetypes = { "help", "terminal", "dashboard", "lazy" },
        },
      })
    end
  }

  -- FZF con Lua
  use {
    "ibhagwan/fzf-lua",
    requires = { "nvim-tree/nvim-web-devicons" }
  }
end)
