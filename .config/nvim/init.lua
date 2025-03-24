--  based upon https://martinlwx.github.io/en/config-neovim-from-scratch/
require("config.lazy")
require("config.options")
require("config.keymaps")
require("config.treefinder")
require("config.lsp").setup()
require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
    },
})


