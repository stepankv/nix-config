{ ... }:

{
  system.stateVersion = "25.11";

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 15;
  boot.loader.systemd-boot.enable = true;

  boot.initrd.luks.devices."luks-9a0114c3-68cf-4d00-a5dd-ccb84498ff5c".crypttabExtraOpts = [
    "tpm2-device=auto"
    "tries=5"
  ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.power-profiles-daemon.enable = true;

  security.pam.services.sudo.fprintAuth = false;
}
