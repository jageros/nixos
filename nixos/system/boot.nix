{ pkgs, ... }: {
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        consoleMode = "auto";
        configurationLimit = 5;
      };
    };
    tmp.cleanOnBoot = true;
    # Use the default kernel with the legacy NVIDIA driver.
    kernelPackages = pkgs.linuxPackages;
  };
}
