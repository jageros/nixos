{ config, ... }:
{
  qt.enable = true;
  programs.dconf.enable = true;

  services = {
    libinput.enable = true;
    xserver.xkb = {
      layout = config.var.keyboardLayout;
      variant = "";
    };
    gnome.gnome-keyring.enable = true;
    dbus.enable = true;
    geoclue2.enable = true;
    gvfs.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
    udisks2.enable = true;
  };
}
