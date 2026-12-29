{
  keymaps = [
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
