{ config, ... }: {
  imports = [ ../../nixos/variables-config.nix ];

  config.var = {
    hostname = "jager-desktop";
    username = "jager";
    configDirectory = "/home/${config.var.username}/.config/nixos";

    keyboardLayout = "us";

    location = "Guangzhou";
    timeZone = "Asia/Shanghai";
    defaultLocale = "en_US.UTF-8";
    extraLocale = "en_US.UTF-8";

    git.username = config.var.username;

    autoUpgrade = false;
    autoGarbageCollector = true;

    # Choose your theme variables here
    theme = import ../../themes/var/2025.nix;
  };
}
