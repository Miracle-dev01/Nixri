{ pkgs, ... }:

{
  systemd.services.empty-trash-on-boot = {
    description = "Remove Trash files older than 7 days";

    wantedBy = [ "multi-user.target" ];
    after = [ "local-fs.target" ];

    serviceConfig = {
      Type = "oneshot";
      User = "miracle";
    };

    script = ''
      for dir in \
        /home/miracle/.local/share/Trash/files \
        /home/miracle/.local/share/Trash/info
      do
        if [ -d "$dir" ]; then
          ${pkgs.findutils}/bin/find "$dir" -mindepth 1 -mtime +7 -delete
        fi
      done
    '';
  };
}
