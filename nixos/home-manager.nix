{ config, inputs, ... }: {
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    extraSpecialArgs = { inherit inputs; };

    users.${config.var.username} = {
      xdg.configFile."mimeapps.list".force = true;
    };
  };
}
