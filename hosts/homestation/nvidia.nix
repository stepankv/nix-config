{ config, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];
  environment.sessionVariables.__GL_SHADER_DISK_CACHE_SIZE = toString (10 * 1024 * 1024 * 1024);

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      modesetting.enable = true;
      powerManagement.enable = true;
      open = true;
      nvidiaSettings = true;
    };
  };
}
