{ lib, ... }:

{
  imports = [
    ../../modules/nixos
    ./configuration.nix
    ./hardware-configuration.nix
    ./nvidia.nix
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
      "nvidia-x11"
      "nvidia-settings"
      "nvidia-kernel-modules"
    ];
}
