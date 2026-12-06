return {
     {
         "nvim-telescope/telescope.nvim",
         dependencies = {
             "nvim-lua/plenary.nvim",
             "Snikimonkd/telescope-git-conflicts.nvim",
             "nvim-telescope/telescope-live-grep-args.nvim",
         },
        keys = {
            { "fr", function() require("telescope.builtin").oldfiles() end, desc = "Find Recent Files" },
            { "ff", function() require("telescope.builtin").find_files() end, desc = "Fuzzy find files" },
            { "fg", function() require("telescope-live-grep-args.shortcuts").grep_word_under_cursor() end, mode = "n", desc = "Live grep word under cursor" },
            { "fg", function() require("telescope-live-grep-args.shortcuts").grep_visual_selection() end, mode = "x", desc = "Live grep visual selection" },
            { "gr", function() require("telescope.builtin").lsp_references() end, desc = "Show LSP references" },
            { "gd", function() require("telescope.builtin").lsp_definitions() end, desc = "Go to definition" },
            { "<leader><Tab>", function() require("telescope.builtin").buffers() end, desc = "Show buffers" },
        },
     },
     -- file browser for telescope
     {
         "nvim-telescope/telescope-file-browser.nvim",
         dependencies = {
             "nvim-telescope/telescope.nvim",
             "nvim-lua/plenary.nvim",
         },
     },
    -- Lualine status bar
    { 
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    { "neovim/nvim-lspconfig" },
    -- Mason for lsp config
    {
        "williamboman/mason.nvim",
        opts = {
            firewall = {
                enabled = true,
            },
        },
    },
    -- Dont know why this
--    { "hrsh7th/nvim-cmp" }, -- The completion plugin
--    { "hrsh7th/cmp-buffer" }, -- Buffer completions
--    { "hrsh7th/cmp-path" }, -- Path completions
--    { "hrsh7th/cmp-cmdline" }, -- Cmdline completions
--    { "hrsh7th/cmp-nvim-lsp" }, -- LSP source for nvim-cmp
--    { "ray-x/lsp_signature.nvim" },
    {
        "f-person/git-blame.nvim",
        branch = "main",
        event = "VeryLazy",
        keys = {
            { "tg", "<cmd>GitBlameToggle<cr>", desc = "Toggle Git blame line" },
            { "gb", "<cmd>GitBlameCopyCommitURL<cr><cmd>echo 'Commit URL copied.'<cr>", desc = "Copy commit URL" },
        },
        opts = {
            enabled = true,
            message_template = " <summary> • <date> • <author> • <<sha>>",
            date_format = "%d-%m-%Y %H:%M:%S",
            virtual_text_column = 1,
        },
    },
    -- projects in nvim
    {
        "ahmedkhalf/project.nvim",
        lazy = false,
        keys = {
            { "fd", "<cmd>Telescope projects<cr>", desc = "Show projects" },
        },
        config = function()
            require("project_nvim").setup({
                detection_methods = { "pattern" },
                patterns = { ".git", ".nvim" },
                show_hidden = true,
            })
        end,
    },
    -- yank history
    {
        "gbprod/yanky.nvim",
        dependencies = { "nvim-telescope/telescope.nvim" },
        keys = {
            { "yh", "<cmd>Telescope yank_history<cr>", desc = "Show yank history" },
        },
        config = function()
            require("yanky").setup({
                ring = {
                    history_length = 20,
                    storage = "memory",
                },
                system_clipboard = {
                    sync_with_ring = false,
                },
            })
            require("telescope").load_extension("yank_history")
        end
    },
 }
