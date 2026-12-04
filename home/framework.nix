{ ... }:

{
  imports = [ ./linux.nix ];

  dconf.settings."org/gnome/settings-daemon/plugins/power".ambient-enabled = false;

  dconf.settings."org/gnome/desktop/peripherals/touchpad" = {
    accel-profile = "adaptive";
    natural-scroll = false;
    speed = -0.16;
    two-finger-scrolling-enabled = true;
  };

  home.stateVersion = "25.11";
}
