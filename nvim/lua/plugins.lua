-- packer.nvim is archived and still calls vim.tbl_islist, removed in Neovim 0.13 (renamed vim.islist in 0.10).
vim.tbl_islist = vim.tbl_islist or vim.islist

return require('packer').startup(function()
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    use {"neovim/nvim-lspconfig", config = [[require('config.lsp')]]}

    use {"rhysd/git-messenger.vim"} -- git browser
    use 'hrsh7th/nvim-cmp' -- Autocompletion plugin
    use 'hrsh7th/cmp-nvim-lsp' -- LSP source for nvim-cmp
    use 'hrsh7th/cmp-buffer' -- Buffer words source for nvim-cmp
    use 'saadparwaiz1/cmp_luasnip' -- Snippets source for nvim-cmp
    use 'L3MON4D3/LuaSnip' -- Snippets plugin
    use {'neoclide/coc.nvim', branch = 'release'}

    use {
        "nvimtools/none-ls.nvim",
        config = [[require('config.none_ls')]],
        requires = {"nvim-lua/plenary.nvim"}
    }

    use {
        'nvim-treesitter/nvim-treesitter',
        branch = 'master', -- config.treesitter uses the master API (main is a rewrite without nvim-treesitter.configs)
        event = "BufEnter",
        run = ':TSUpdate',
        config = [[require('config.treesitter')]]
    }

    use {"rrethy/nvim-base16", event = "VimEnter"}

    use {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.4',
        requires = {{'nvim-lua/plenary.nvim'}},
        event = "BufEnter",
        config = [[require('config.telescope')]]
    }

    use 'chrisbra/csv.vim'

    use 'othree/html5.vim'
    use 'pangloss/vim-javascript'
    use {
        'evanleck/vim-svelte',
        branch = 'main'
    }
end)
