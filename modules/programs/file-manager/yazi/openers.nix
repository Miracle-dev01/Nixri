{
  opener = {
    zen = [
      {
        run = "zen-beta %s";
        orphan = true;
        desc = "Zen Browser";
      }
    ];

    sioyek = [
      {
        run = "sioyek %s";
        orphan = true;
        desc = "Sioyek PDF Reader";
      }
    ];

    chromium = [
      {
        run = "chromium %s";
        orphan = true;
        desc = "Chromium Browser";
      }
    ];

    reveal = [
      {
        run = ''thunar "$(dirname "$1")"'';
        desc = "Reveal";
        for = "linux";
      }
    ];
  };

  open.prepend_rules = [
    {
      mime = "application/pdf";
      use = [
        "zen"
        "sioyek"
        "chromium"
      ];
    }
  ];
}
