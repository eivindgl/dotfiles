return {
    -- the colorscheme should be available when starting Neovim
    {
      "folke/tokyonight.nvim",
      lazy = true, -- make sure we load this during startup if it is your main colorscheme
      --priority = 1000, -- make sure to load this before all the other start plugins
    },

    {
        -- Formatter referenced here:
        -- https://bread-man88.github.io/blog/programming/2025/03/14/simple-nvim-config.html
      "stevearc/conform.nvim"
    },

    {
        "junegunn/fzf",
        build = ":call fzf#install()",
    },
{
  "junegunn/fzf.vim",
  dependencies = { "junegunn/fzf" }
},

    {
        "neovim/nvim-lspconfig",
        dependencies = {
    -- Automatically install LSPs
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    
    -- LSP status and UI improvements
    "j-hui/fidget.nvim",
    
    -- Additional lua configuration for nvim
    "folke/neodev.nvim",
  },
    },
    {
        "tpope/vim-surround",
    },
    {
        "tpope/vim-fugitive",
        keys = {
    -- Main fugitive commands
    { "<leader>gs", ":Git<CR>", desc = "Git status (fugitive)" },
    { "<leader>gc", ":Git commit<CR>", desc = "Git commit" },
    { "<leader>gp", ":Git push<CR>", desc = "Git push" },
    { "<leader>gl", ":Git pull<CR>", desc = "Git pull" },
    { "<leader>gf", ":Git fetch<CR>", desc = "Git fetch" },
    
    -- Branch operations
    { "<leader>gb", ":Git branch<CR>", desc = "Git branches" },
    { "<leader>gco", ":Git checkout ", desc = "Git checkout" },
    { "<leader>gcb", ":Git checkout -b ", desc = "Git checkout new branch" },
    
    -- Diff commands
    { "<leader>gd", ":Gdiffsplit<CR>", desc = "Git diff" },
    { "<leader>gds", ":Gdiffsplit HEAD<CR>", desc = "Git diff staged" },
    
    -- Blame
    { "<leader>gbl", ":Git blame<CR>", desc = "Git blame" },
    
    -- Log commands
    { "<leader>glo", ":Git log<CR>", desc = "Git log" },
    { "<leader>glg", ":Git log --graph --oneline<CR>", desc = "Git log graph" },
    
    -- Conflict resolution helpers
    { "<leader>gj", ":diffget //3<CR>", desc = "Get diff from right (merge)" },
    { "<leader>gk", ":diffget //2<CR>", desc = "Get diff from left (merge)" },
    
    -- Browse on GitHub/GitLab (requires fugitive and rhubarb)
    { "<leader>go", ":GBrowse<CR>", desc = "Open in browser" },
  },
  dependencies = {
    -- Optional: Add rhubarb for GitHub integration
    "tpope/vim-rhubarb",
  },
  config = function()
    -- Additional configuration for Fugitive
    
    -- Auto-delete fugitive buffers when you navigate away from them
    vim.api.nvim_create_autocmd("BufReadPost", {
      pattern = "fugitive://*",
      command = "set bufhidden=delete"
    })
    
    -- Enhance the commit message experience
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "gitcommit",
      callback = function()
        -- Spell checking for commit messages
        vim.opt_local.spell = true
        -- Start in insert mode for commit messages
        vim.cmd("startinsert")
        -- Move cursor to the beginning of the file
        vim.api.nvim_win_set_cursor(0, {1, 0})
      end
    })
    
    -- Create custom commands for common workflows
    vim.api.nvim_create_user_command("Greview", "Git! diff --staged", {})
    vim.api.nvim_create_user_command("Gdiff", "Gdiffsplit", {})
    vim.api.nvim_create_user_command("Gstash", "Git! stash", {})
    vim.api.nvim_create_user_command("Gstashpop", "Git! stash pop", {})
  end,
    },
    {
        "mbbill/undotree",
    },

    {
        "shaunsingh/nord.nvim",
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
          -- load the colorscheme here
          vim.cmd([[colorscheme nord]])
        end,
      },
  

    -- I have a separate config.mappings file where I require which-key.
    -- With lazy the plugin will be automatically loaded when it is required somewhere
    { 
"folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
    },
  
    {
      "nvim-neorg/neorg",
      -- lazy-load on filetype
      ft = "norg",
      -- options for neorg. This will automatically call `require("neorg").setup(opts)`
      opts = {
        load = {
          ["core.defaults"] = {},
        },
      },
    },
  
    {
      "dstein64/vim-startuptime",
      -- lazy-load on a command
      cmd = "StartupTime",
      -- init is called during startup. Configuration for vim plugins typically should be set in an init function
      init = function()
        vim.g.startuptime_tries = 10
      end,
    },
  
    {
      "hrsh7th/nvim-cmp",
      -- load cmp on InsertEnter
      event = "InsertEnter",
      -- these dependencies will only be loaded when cmp loads
      -- dependencies are always lazy-loaded unless specified otherwise
      dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "saadparwaiz1/cmp_luasnip",
        "L3MON4D3/LuaSnip",
      },
      config = function()
        -- ...
      end,
    },
  
    -- if some code requires a module from an unloaded plugin, it will be automatically loaded.
    -- So for api plugins like devicons, we can always set lazy=true
    { "nvim-tree/nvim-web-devicons", lazy = true },
  
    -- you can use the VeryLazy event for things that can
    -- load later and are not important for the initial UI
    { "stevearc/dressing.nvim", event = "VeryLazy" },
  
    {
      "Wansmer/treesj",
      keys = {
        { "J", "<cmd>TSJToggle<cr>", desc = "Join Toggle" },
      },
      opts = { use_default_keymaps = false, max_join_length = 150 },
    },
  
    {
      "monaqa/dial.nvim",
      -- lazy-load on keys
      -- mode is `n` by default. For more advanced options, check the section on key mappings
      keys = { "<C-a>", { "<C-x>", mode = "n" } },
    },
  
    -- local plugins need to be explicitly configured with dir
    --{ dir = "~/projects/secret.nvim" },
  
    -- you can use a custom url to fetch a plugin
    --{ url = "git@github.com:folke/noice.nvim.git" },
  
    -- local plugins can also be configured with the dev option.
    -- This will use {config.dev.path}/noice.nvim/ instead of fetching it from GitHub
    -- With the dev option, you can easily switch between the local and installed version of a plugin
    -- { "folke/noice.nvim", dev = true },
  }
  
