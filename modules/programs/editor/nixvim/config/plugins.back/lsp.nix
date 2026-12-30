{
  plugins.lsp = {
    enable = true;
    inlayHints = true;
    servers = {
      basedpyright.enable = true;
      ruff.enable = true;
      rust_analyzer = {
        enable = true;
        installCargo = false;
        installRustc = false;
        settings.check.command = "clippy";
      };
      ts_ls.enable = true;
      eslint.enable = true;
      html.enable = true;
      cssls.enable = true;
    };
  };

  diagnostic.settings = {
    virtual_text = {
      enable = true;
      spacing = 2;
      prefix = "●";
    };
    severity_sort = true;
    float = {
      border = "rounded";
      source = "always";
    };
    signs.text = {
      "1" = "󰅚";
      "2" = "󰀪";
      "3" = "󰋽";
      "4" = "󰌶";
    };
    underline = true;
    update_in_insert = false;
  };
}
