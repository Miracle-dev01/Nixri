{
  colorschemes.catppuccin = {
    enable = true;
    settings.flavour = "mocha";
  };

  plugins = {
    web-devicons.enable = true;

    nvim-tree = {
      enable = true;
      settings = {
        view.width = 32;
        renderer = {
          group_empty = true;
          indent_markers.enable = true;
          icons.show.git = true;
        };
        filters.dotfiles = false;
        git.enable = true;
        actions.open_file.quit_on_open = false;
      };
    };

    ts-autotag = {
      enable = true;
      settings.opts = {
        enable_close = true;
        enable_close_on_slash = true;
        enable_rename = true;
      };
    };

    bufferline.enable = true;
    lualine.enable = true;
    telescope.enable = true;
    which-key.enable = true;
    treesitter.enable = true;
    indent-blankline.enable = true;
    nvim-autopairs.enable = true;
    comment.enable = true;
    trouble.enable = true;
    tmux-navigator.enable = true;
  };
}
