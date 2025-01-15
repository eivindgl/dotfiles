return {
    {
        --  luarocks.nvim is a Neovim plugin designed to streamline the installation of luarocks packages directly within Neovim. 
        --  It simplifies the process of managing Lua dependencies, ensuring a hassle-free experience for Neovim users.
        "vhyrro/luarocks.nvim",
        priority = 1000, -- Very high priority is required, luarocks.nvim should run as the first plugin in your config.
        config = true,
      },

      {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = {
          "nvim-tree/nvim-web-devicons",
        },
        config = function()
          require("nvim-tree").setup {}
        end,
      },
}