{ station, ... }:

{
  services.xremap = {
    enable = true;
    serviceMode = "user";
    userName = station.username;
    withGnome = true;
    extraArgs = [
      "--watch=device"
      "--no-window-logging"
      "--allow-launch=false"
    ];
    yamlConfig = builtins.readFile ../../assets/xremap.yml;
  };
}
