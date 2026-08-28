-- ============================================================
-- Brijes' Neovim configuration
-- C + Python
-- Fedora Workstation 44
-- Neovim 0.12+
-- ============================================================


-- ============================================================
-- 1. BASIC SETTINGS
-- ============================================================

-- Leader key.
-- Many custom shortcuts below will begin with Space.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Normal line numbers.
vim.opt.number = true

-- Do NOT use relative numbers.
vim.opt.relativenumber = false

-- Enable true-color themes.
vim.opt.termguicolors = true

-- Highlight the line containing your cursor.
vim.opt.cursorline = true

-- Keep 8 lines visible above/below your cursor while scrolling.
vim.opt.scrolloff = 8

-- Keep some horizontal space around the cursor too.
vim.opt.sidescrolloff = 8

-- Enable mouse support.
vim.opt.mouse = "a"

-- Use Fedora/system clipboard.
vim.opt.clipboard = "unnamedplus"

-- Don't wrap long code lines.
vim.opt.wrap = false

-- Better command-line completion.
vim.opt.wildmode = "longest:full,full"

-- Search while typing.
vim.opt.incsearch = true

-- Ignore case when searching.
vim.opt.ignorecase = true

-- Unless you use uppercase letters.
vim.opt.smartcase = true

-- Highlight search matches.
vim.opt.hlsearch = true

-- Better split behavior.
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Rounded floating windows.
vim.o.winborder = "rounded"

-- Show a sign column for errors/warnings.
-- Prevents text from jumping left/right.
vim.opt.signcolumn = "yes"

-- Faster UI updates.
vim.opt.updatetime = 250

-- How long Neovim waits for key combinations.
vim.opt.timeoutlen = 400

-- Save undo history even after closing Neovim.
vim.opt.undofile = true

-- Don't create old Vim swap files.
vim.opt.swapfile = false

-- Better completion menu behavior.
vim.opt.completeopt = { "menu", "menuone", "noselect" }


-- ============================================================
-- 2. INDENTATION
-- ============================================================

-- Use spaces instead of real tab characters.
vim.opt.expandtab = true

-- Tab visually equals 4 spaces.
vim.opt.tabstop = 4

-- Indenting uses 4 spaces.
vim.opt.shiftwidth = 4

-- Smart automatic indentation.
vim.opt.smartindent = true


-- ============================================================
-- 3. BASIC KEYBINDS
-- ============================================================

local map = vim.keymap.set


-- Save file with Space + w
map("n", "<leader>w", "<cmd>w<CR>", {
    desc = "Save file"
})

-- Quit with Space + q
map("n", "<leader>q", "<cmd>q<CR>", {
    desc = "Quit"
})

-- Clear search highlighting with Esc.
map("n", "<Esc>", "<cmd>nohlsearch<CR>")


-- ============================================================
-- WINDOW MOVEMENT
-- ============================================================

-- Instead of:
--
-- Ctrl-w h
-- Ctrl-w j
-- Ctrl-w k
-- Ctrl-w l
--
-- you can simply use Ctrl + direction key.

map("n", "<C-h>", "<C-w>h", {
    desc = "Move to left window"
})

map("n", "<C-j>", "<C-w>j", {
    desc = "Move to lower window"
})

map("n", "<C-k>", "<C-w>k", {
    desc = "Move to upper window"
})

map("n", "<C-l>", "<C-w>l", {
    desc = "Move to right window"
})


-- ============================================================
-- 4. INSTALL LAZY.NVIM
--
-- lazy.nvim is our plugin manager.
--
-- It downloads and manages the plugins below automatically.
-- ============================================================

local lazypath =
    vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)


-- ============================================================
-- 5. PLUGINS
-- ============================================================

require("lazy").setup({

    -- ========================================================
    -- CATPPUCCIN THEME
    -- ========================================================

    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,

        config = function()

            require("catppuccin").setup({
                flavour = "mocha",

                transparent_background = false,

                integrations = {
                    treesitter = true,
                    telescope = {
                        enabled = true,
                    },
                    mason = true,
                    native_lsp = {
                        enabled = true,
                    },
                },
            })

            vim.cmd.colorscheme("catppuccin")
        end,
    },


    -- ========================================================
    -- ICONS
    --
    -- Provides file/language icons to other plugins.
    -- ========================================================

    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
    },


    -- ========================================================
    -- LUALINE
    --
    -- Pretty status bar at the bottom.
    -- ========================================================

    {
        "nvim-lualine/lualine.nvim",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("lualine").setup({
                options = {
                    theme = "catppuccin",
                    globalstatus = true,
                    section_separators = {
                        left = "",
                        right = "",
                    },
                    component_separators = {
                        left = "│",
                        right = "│",
                    },
                },

                sections = {

                    lualine_a = {
                        "mode",
                    },

                    lualine_b = {
                        "branch",
                        "diff",
                    },

                    lualine_c = {
                        {
                            "filename",
                            path = 1,
                        },
                    },

                    lualine_x = {
                        "diagnostics",
                        "encoding",
                        "filetype",
                    },

                    lualine_y = {
                        "progress",
                    },

                    lualine_z = {
                        "location",
                    },
                },
            })
        end,
    },


    -- ========================================================
    -- BUFFERLINE
    --
    -- Shows open files across the top of Neovim.
    -- ========================================================

    {
        "akinsho/bufferline.nvim",

        version = "*",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("bufferline").setup({
                options = {

                    diagnostics = "nvim_lsp",

                    separator_style = "slant",

                    show_buffer_close_icons = true,

                    show_close_icon = false,

                    always_show_bufferline = true,
                },
            })

        end,
    },


    -- ========================================================
    -- TELESCOPE
    --
    -- Fuzzy file finder.
    --
    -- Space + f f = find files
    -- Space + f g = search text inside project
    -- Space + f b = show open buffers
    -- ========================================================

    {
        "nvim-telescope/telescope.nvim",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()

            local telescope =
                require("telescope")

            local builtin =
                require("telescope.builtin")

            telescope.setup({
                defaults = {

                    layout_strategy = "horizontal",

                    sorting_strategy = "ascending",

                    layout_config = {
                        prompt_position = "top",
                    },

                    border = true,

                    winblend = 0,
                },
            })


            map(
                "n",
                "<leader>ff",
                builtin.find_files,
                {
                    desc = "Find files"
                }
            )

            map(
                "n",
                "<leader>fg",
                builtin.live_grep,
                {
                    desc = "Search project text"
                }
            )

            map(
                "n",
                "<leader>fb",
                builtin.buffers,
                {
                    desc = "Open buffers"
                }
            )

            map(
                "n",
                "<leader>fh",
                builtin.help_tags,
                {
                    desc = "Search Neovim help"
                }
            )

        end,
    },


    -- ========================================================
    -- TREESITTER
    --
    -- Better syntax highlighting for:
    --
    -- C
    -- Python
    -- Lua
    -- Bash
    -- Markdown
    -- ========================================================

    {
        "nvim-treesitter/nvim-treesitter",

        lazy = false,

        build = ":TSUpdate",

        config = function()

            local treesitter =
                require("nvim-treesitter")

            treesitter.install({
                "c",
                "python",
                "lua",
                "bash",
                "markdown",
                "markdown_inline",
            })

            vim.api.nvim_create_autocmd(
                "FileType",
                {

                    pattern = {
                        "c",
                        "python",
                        "lua",
                        "bash",
                        "markdown",
                    },

                    callback = function()

                        vim.treesitter.start()

                    end,
                }
            )

        end,
    },


    -- ========================================================
    -- INDENT GUIDES
    --
    -- Shows subtle vertical indentation lines.
    -- ========================================================

    {
        "lukas-reineke/indent-blankline.nvim",

        main = "ibl",

        opts = {
            indent = {
                char = "│",
            },

            scope = {
                enabled = true,
            },
        },
    },


    -- ========================================================
    -- WHICH-KEY
    --
    -- Shows available shortcuts after pressing Space.
    --
    -- Very useful while you're learning.
    -- ========================================================

    {
        "folke/which-key.nvim",

        event = "VeryLazy",

        opts = {},
    },


    -- ========================================================
    -- MASON
    --
    -- Installs language servers for programming.
    -- ========================================================

    {
        "mason-org/mason.nvim",

        opts = {
            ui = {
                border = "rounded",
            },
        },
    },


    -- ========================================================
    -- NVIM-LSPCONFIG
    --
    -- Tells Neovim how language servers work.
    -- ========================================================

    {
        "neovim/nvim-lspconfig",
    },


    -- ========================================================
    -- MASON-LSPCONFIG
    --
    -- Automatically installs:
    --
    -- clangd -> C/C++
    -- pyright -> Python
    -- ========================================================

    {
        "mason-org/mason-lspconfig.nvim",

        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },

        opts = {

            ensure_installed = {
                "clangd",
                "pyright",
            },

            automatic_enable = true,
        },
    },


    -- ========================================================
    -- AUTOCOMPLETION
    --
    -- nvim-cmp provides the completion menu.
    -- ========================================================

    {
        "hrsh7th/nvim-cmp",

        dependencies = {

            "hrsh7th/cmp-nvim-lsp",

            "hrsh7th/cmp-buffer",

            "hrsh7th/cmp-path",

            "L3MON4D3/LuaSnip",

            "saadparwaiz1/cmp_luasnip",

            "rafamadriz/friendly-snippets",
        },

        config = function()

            local cmp =
                require("cmp")

            local luasnip =
                require("luasnip")

            require("luasnip.loaders.from_vscode")
                .lazy_load()


            cmp.setup({

                snippet = {

                    expand = function(args)

                        luasnip.lsp_expand(
                            args.body
                        )

                    end,
                },


                mapping =
                    cmp.mapping.preset.insert({

                        -- Move DOWN the suggestion menu.
                        ["<C-j>"] =
                            cmp.mapping.select_next_item(),

                        -- Move UP the suggestion menu.
                        ["<C-k>"] =
                            cmp.mapping.select_prev_item(),

                        -- Accept selected completion.
                        ["<CR>"] =
                            cmp.mapping.confirm({
                                select = true,
                            }),

                        -- Open completion menu manually.
                        ["<C-Space>"] =
                            cmp.mapping.complete(),

                        -- Close completion menu.
                        ["<C-e>"] =
                            cmp.mapping.abort(),
                    }),


                sources =
                    cmp.config.sources({

                        {
                            name = "nvim_lsp",
                        },

                        {
                            name = "luasnip",
                        },

                        {
                            name = "path",
                        },

                        {
                            name = "buffer",
                        },

                    }),
            })

        end,
    },


    -- ========================================================
    -- GITSIGNS
    --
    -- Shows changed lines when working in Git repositories.
    -- ========================================================

    {
        "lewis6991/gitsigns.nvim",

        opts = {},
    },

})


-- ============================================================
-- 6. LSP AUTOCOMPLETE CAPABILITIES
-- ============================================================

local capabilities =
    require("cmp_nvim_lsp")
        .default_capabilities()

vim.lsp.config("*", {
    capabilities = capabilities,
})


-- ============================================================
-- 7. DIAGNOSTICS
--
-- Programming errors and warnings.
-- ============================================================

vim.diagnostic.config({

    virtual_text = {
        spacing = 4,
        prefix = "●",
    },

    signs = true,

    underline = true,

    update_in_insert = false,

    severity_sort = true,

    float = {
        border = "rounded",
        source = true,
    },
})


-- ============================================================
-- 8. LSP KEYBINDS
--
-- These only become active when working in a file with
-- a language server, such as C or Python.
-- ============================================================

vim.api.nvim_create_autocmd(
    "LspAttach",
    {

        callback = function(event)

            local opts = {
                buffer = event.buf,
            }


            -- Go to definition.
            map(
                "n",
                "gd",
                vim.lsp.buf.definition,
                vim.tbl_extend(
                    "force",
                    opts,
                    {
                        desc = "Go to definition"
                    }
                )
            )


            -- Show information about whatever is under cursor.
            map(
                "n",
                "K",
                vim.lsp.buf.hover,
                vim.tbl_extend(
                    "force",
                    opts,
                    {
                        desc = "Show documentation"
                    }
                )
            )


            -- Rename variable/function.
            map(
                "n",
                "<leader>rn",
                vim.lsp.buf.rename,
                vim.tbl_extend(
                    "force",
                    opts,
                    {
                        desc = "Rename symbol"
                    }
                )
            )


            -- Code actions/fixes.
            map(
                "n",
                "<leader>ca",
                vim.lsp.buf.code_action,
                vim.tbl_extend(
                    "force",
                    opts,
                    {
                        desc = "Code action"
                    }
                )
            )


            -- Show error details.
            map(
                "n",
                "<leader>e",
                vim.diagnostic.open_float,
                vim.tbl_extend(
                    "force",
                    opts,
                    {
                        desc = "Show error"
                    }
                )
            )


            -- Next error.
            map(
                "n",
                "]d",
                function()
                    vim.diagnostic.jump({
                        count = 1,
                    })
                end,
                opts
            )


            -- Previous error.
            map(
                "n",
                "[d",
                function()
                    vim.diagnostic.jump({
                        count = -1,
                    })
                end,
                opts
            )

        end,
    }
)


-- ============================================================
-- 9. BUFFER / MULTIPLE FILE KEYBINDS
-- ============================================================

-- Next open file.
map(
    "n",
    "<Tab>",
    "<cmd>bnext<CR>",
    {
        desc = "Next buffer"
    }
)

-- Previous open file.
map(
    "n",
    "<S-Tab>",
    "<cmd>bprevious<CR>",
    {
        desc = "Previous buffer"
    }
)

-- Close current buffer.
map(
    "n",
    "<leader>bd",
    "<cmd>bdelete<CR>",
    {
        desc = "Close buffer"
    }
)


-- ============================================================
-- 10. C PROGRAMMING SHORTCUTS
-- ============================================================

-- Compile the current C file.
map(
    "n",
    "<leader>cc",
    function()

        vim.cmd("write")

        local file =
            vim.fn.expand("%")

        local output =
            vim.fn.expand("%:r")

        vim.cmd(
            "!" ..
            "gcc -Wall -Wextra -g " ..
            vim.fn.shellescape(file) ..
            " -o " ..
            vim.fn.shellescape(output)
        )

    end,

    {
        desc = "Compile C file"
    }
)


-- Run the compiled current C program.
map(
    "n",
    "<leader>cr",
    function()

        local output =
            "./" .. vim.fn.expand("%:r")

        vim.cmd(
            "!" ..
            vim.fn.shellescape(output)
        )

    end,

    {
        desc = "Run C program"
    }
)


-- ============================================================
-- 11. PYTHON SHORTCUT
-- ============================================================

map(
    "n",
    "<leader>pr",
    function()

        vim.cmd("write")

        vim.cmd(
            "!" ..
            "python3 " ..
            vim.fn.shellescape(
                vim.fn.expand("%")
            )
        )

    end,

    {
        desc = "Run Python file"
    }
)
