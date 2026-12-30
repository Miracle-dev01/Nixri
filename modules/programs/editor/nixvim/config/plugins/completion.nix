{ lib, ... }:
{
  plugins = {
    luasnip.enable = true;
    cmp = {
      enable = true;
      autoEnableSources = true;
      settings = {
        snippet.expand = lib.nixvim.mkRaw ''
          function(args)
            require("luasnip").lsp_expand(args.body)
          end
        '';
        mapping = lib.nixvim.mkRaw ''
          {
            ["<C-Space>"] = require("cmp").mapping.complete(),
            ["<CR>"] = require("cmp").mapping.confirm({ select = true }),
            ["<Tab>"] = require("cmp").mapping.select_next_item(),
            ["<S-Tab>"] = require("cmp").mapping.select_prev_item(),
          }
        '';
        sources = [
          { name = "nvim_lsp"; }
          { name = "luasnip"; }
          { name = "path"; }
          { name = "buffer"; }
        ];
      };
    };
  };
}
