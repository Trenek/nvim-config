vim.cmd.packadd('nvim.undotree')

vim.g.loaded_netrwPlugin = 1

vim.pack.add({
    -- kolorki
    { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine-moon' },
    { src = 'https://github.com/morhetz/gruvbox' },
    { src = 'https://github.com/folke/tokyonight.nvim' },
    { src = 'https://github.com/Rigellute/shades-of-purple.vim' },

    -- nice interface looks
    -- wybieracz
    { src = 'https://github.com/folke/snacks.nvim' },

    -- pobieracze
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter' }, -- treesitter parsers
    { src = 'https://github.com/mason-org/mason.nvim' }, -- everything
    { src = 'https://github.com/neovim/nvim-lspconfig' }, -- lsp default configs
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' }, -- auto-enabling mason's lsps

    -- dap
    { src = 'https://github.com/mfussenegger/nvim-dap' },
    { src = 'https://github.com/igorlfs/nvim-dap-view' },

    -- some useful things
    { src = 'https://github.com/chentoast/marks.nvim' }, -- Marks Niceties 
    { src = 'https://github.com/tpope/vim-fugitive' }, -- Git integration
    { src = 'https://github.com/stevearc/overseer.nvim' }, -- Building Tool

    -- ikonki
    { src = 'https://github.com/nvim-mini/mini.icons' },
    { src = 'https://github.com/comfysage/adorn.nvim' }, -- ikonki w nvim-dir

    -- random
    { src = 'https://github.com/goolord/alpha-nvim' },
    { src = 'https://github.com/eandrju/cellular-automaton.nvim' },
    { src = 'https://github.com/folke/which-key.nvim' },
    -- { src = 'https://github.com/dstein64/vim-startuptime' },

    -- python
    { src = 'https://github.com/ajbucci/ipynb.nvim' },
    { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim' },
})

vim.pack.add({
    { src = 'https://github.com/Julian/lean.nvim' }
}, {
    load = function() end
})
