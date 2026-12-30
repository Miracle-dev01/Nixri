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
      };
    };
  };
}
