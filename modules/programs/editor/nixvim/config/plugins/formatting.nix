{
  plugins.conform-nvim = {
    enable = true;

    settings = {
      formatters_by_ft = {
        python = [ "ruff_format" ];
        rust = [ "rustfmt" ];

        javascript = [ "prettierd" "prettier" ];
        javascriptreact = [ "prettierd" "prettier" ];
        typescript = [ "prettierd" "prettier" ];
        typescriptreact = [ "prettierd" "prettier" ];

        html = [ "prettierd" "prettier" ];
        css = [ "prettierd" "prettier" ];
        scss = [ "prettierd" "prettier" ];
        json = [ "prettierd" "prettier" ];
        markdown = [ "prettierd" "prettier" ];

        nix = [ "nixfmt" ];
        lua = [ "stylua" ];
      };

      formatters = {
        prettier = {
          prepend_args = [
            "--semi"
            "--single-quote"
            "--trailing-comma"
            "all"
          ];
        };

        prettierd = {
          prepend_args = [
            "--semi"
            "--single-quote"
            "--trailing-comma"
            "all"
          ];
        };
      };

      format_on_save = {
        timeout_ms = 2000;
        lsp_format = "fallback";
      };
    };
  };
}
