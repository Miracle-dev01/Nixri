{
  keymaps = [
    # General
    {
      mode = "n";
      key = "<leader>w";
      action = "<cmd>write<cr>";
      options.desc = "Save file";
    }
    {
      mode = "n";
      key = "<leader>q";
      action = "<cmd>quit<cr>";
      options.desc = "Quit";
    }
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<cr>";
      options.desc = "Clear search highlight";
    }

    # File explorer
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>NvimTreeToggle<cr>";
      options.desc = "Toggle file explorer";
    }

    # Telescope
    {
      mode = "n";
      key = "<leader>ff";
      action = "<cmd>Telescope find_files<cr>";
      options.desc = "Find files";
    }
    {
      mode = "n";
      key = "<leader>fg";
      action = "<cmd>Telescope live_grep<cr>";
      options.desc = "Search project";
    }
    {
      mode = "n";
      key = "<leader>fb";
      action = "<cmd>Telescope buffers<cr>";
      options.desc = "Find buffers";
    }

    # Formatting
    {
      mode = "n";
      key = "<leader>f";
      action = "<cmd>lua require('conform').format({ async = true, lsp_format = 'fallback' })<cr>";
      options.desc = "Format buffer";
    }

    # Buffer navigation
    {
      mode = "n";
      key = "<Tab>";
      action = "<cmd>BufferLineCycleNext<cr>";
      options.desc = "Next buffer";
    }
    {
      mode = "n";
      key = "<S-Tab>";
      action = "<cmd>BufferLineCyclePrev<cr>";
      options.desc = "Previous buffer";
    }

    # Buffer closing
    {
      mode = "n";
      key = "<leader>bc";
      action = "<cmd>bdelete<cr>";
      options.desc = "Close current buffer";
    }
    {
      mode = "n";
      key = "<leader>ba";
      action = "<cmd>%bdelete<cr>";
      options.desc = "Close all buffers";
    }

    # Diagnostics
    {
      mode = "n";
      key = "<leader>xx";
      action = "<cmd>Trouble diagnostics toggle<cr>";
      options.desc = "Diagnostics panel";
    }
    {
      mode = "n";
      key = "[d";
      action = "<cmd>lua vim.diagnostic.goto_prev()<cr>";
      options.desc = "Previous diagnostic";
    }
    {
      mode = "n";
      key = "]d";
      action = "<cmd>lua vim.diagnostic.goto_next()<cr>";
      options.desc = "Next diagnostic";
    }

    # LSP
    {
      mode = "n";
      key = "K";
      action = "<cmd>lua vim.lsp.buf.hover()<cr>";
      options.desc = "Hover documentation";
    }
    {
      mode = "n";
      key = "gd";
      action = "<cmd>lua vim.lsp.buf.definition()<cr>";
      options.desc = "Go to definition";
    }
    {
      mode = "n";
      key = "gr";
      action = "<cmd>lua vim.lsp.buf.references()<cr>";
      options.desc = "Find references";
    }
    {
      mode = "n";
      key = "<leader>rn";
      action = "<cmd>lua vim.lsp.buf.rename()<cr>";
      options.desc = "Rename symbol";
    }
    {
      mode = "n";
      key = "<leader>ca";
      action = ''
        <cmd>lua
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        local supported = false

        for _, client in ipairs(clients) do
          if client:supports_method("textDocument/codeAction") then
            supported = true
            break
          end
        end

        if supported then
          vim.lsp.buf.code_action()
        else
          vim.notify("No attached LSP supports code actions", vim.log.levels.INFO)
        end
        <cr>
      '';
      options.desc = "Code actions";
    }

    {
      mode = "n";
      key = "<leader>llp";
      action = "<cmd>LivePreview start<CR>";
      options.desc = "Start Live Preview";
    }
    {
      mode = "n";
      key = "<leader>lls";
      action = "<cmd>LivePreview close<CR>";
      options.desc = "Stop Live Preview";
    }
  ];
}
