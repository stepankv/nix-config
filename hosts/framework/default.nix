{ lib, ... }:

{
  imports = [
    ../../modules/nixos
    ./configuration.nix
    ./gnome.nix
    ./hardware-configuration.nix
    ./touchpad.nix
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
    ];
}
