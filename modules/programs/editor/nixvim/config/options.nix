{ pkgs, ... }:
{
  enableMan = true;
  viAlias = true;
  vimAlias = true;
  clipboard.register = "unnamedplus";

  globals.mapleader = " ";
  globals.maplocalleader = " ";

  opts = {
    number = true;
    relativenumber = true;
    signcolumn = "yes";
    cursorline = true;
    termguicolors = true;
    mouse = "a";
    wrap = false;
    scrolloff = 8;
    sidescrolloff = 8;
    splitright = true;
    splitbelow = true;
    ignorecase = true;
    smartcase = true;
    hlsearch = true;
    incsearch = true;
    expandtab = true;
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    smartindent = true;
    undofile = true;
    updatetime = 250;
    timeoutlen = 400;
    completeopt = [ "menu" "menuone" "noselect" ];
  };

  extraPackages = with pkgs; [
    ripgrep
    fd
    basedpyright
    ruff
    rust-analyzer
    rustfmt
    nodePackages.typescript-language-server
    vscode-langservers-extracted
    prettier
    prettierd
    eslint_d
    stylua
    wl-clipboard
  ];
}
