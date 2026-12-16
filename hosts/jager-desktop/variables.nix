{ config, ... }: {
  imports = [ ../../shared/variables.nix ];

  config.var = {
    hostname = "jager-desktop";
    username = "jager";
    configDirectory = "/home/${config.var.username}/.config/nixos";

    keyboardLayout = "us";

    timeZone = "Asia/Shanghai";
    defaultLocale = "en_US.UTF-8";
    extraLocale = "en_US.UTF-8";

    git.username = config.var.username;

    autoUpgrade = false;
    autoGarbageCollector = true;
  };
}
