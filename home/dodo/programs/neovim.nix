# Neovim configuration
{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      # Language servers
      nil # Nix LSP
      lua-language-server
      nodePackages.typescript-language-server
      nodePackages.vscode-langservers-extracted # HTML, CSS, JSON
      pyright
      rust-analyzer

      # Formatters
      alejandra # Nix
      stylua # Lua
      prettierd # JS/TS/HTML/CSS
      black # Python

      # Tools
      ripgrep
      fd
    ];

    # Use your own Neovim config or nixvim
    # For a full Lua config, you can use extraLuaConfig
    extraLuaConfig = ''
      -- Basic Neovim settings
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.mouse = 'a'
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
      vim.opt.hlsearch = true
      vim.opt.wrap = false
      vim.opt.breakindent = true
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true
      vim.opt.termguicolors = true
      vim.opt.signcolumn = 'yes'
      vim.opt.clipboard = 'unnamedplus'
      vim.opt.undofile = true

      -- Leader key
      vim.g.mapleader = ' '
      vim.g.maplocalleader = ' '

      -- Basic keymaps
      vim.keymap.set('n', '<leader>w', '<cmd>w<cr>', { desc = 'Save' })
      vim.keymap.set('n', '<leader>q', '<cmd>q<cr>', { desc = 'Quit' })
      vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear highlights' })
    '';

    plugins = with pkgs.vimPlugins; [
      # Colorscheme
      {
        plugin = catppuccin-nvim;
        type = "lua";
        config = ''
          vim.cmd.colorscheme "catppuccin-mocha"
        '';
      }

      # Telescope
      {
        plugin = telescope-nvim;
        type = "lua";
        config = ''
          local telescope = require('telescope')
          telescope.setup{}
          vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>')
          vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>')
          vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<cr>')
        '';
      }
      telescope-fzf-native-nvim

      # Treesitter
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          require('nvim-treesitter.configs').setup {
            highlight = { enable = true },
            indent = { enable = true },
          }
        '';
      }

      # LSP
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = ''
          local lspconfig = require('lspconfig')
          lspconfig.nil_ls.setup{}
          lspconfig.lua_ls.setup{}
          lspconfig.pyright.setup{}
          lspconfig.rust_analyzer.setup{}
        '';
      }

      # Completion
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # File tree
      {
        plugin = neo-tree-nvim;
        type = "lua";
        config = ''
          require('neo-tree').setup{}
          vim.keymap.set('n', '<leader>e', '<cmd>Neotree toggle<cr>')
        '';
      }
      nvim-web-devicons
      plenary-nvim

      # Git
      {
        plugin = gitsigns-nvim;
        type = "lua";
        config = "require('gitsigns').setup{}";
      }

      # Status line
      {
        plugin = lualine-nvim;
        type = "lua";
        config = "require('lualine').setup{}";
      }

      # Which key
      {
        plugin = which-key-nvim;
        type = "lua";
        config = "require('which-key').setup{}";
      }
    ];
  };
}

