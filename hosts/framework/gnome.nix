{ station, ... }:

{
  home-manager.users.${station.username}.dconf.settings = {
    "org/gnome/settings-daemon/plugins/power".ambient-enabled = false;

    "org/gnome/desktop/peripherals/touchpad" = {
      accel-profile = "adaptive";
      disable-while-typing = false;
      natural-scroll = false;
      speed = 0.0;
      two-finger-scrolling-enabled = true;
    };
  };
}
