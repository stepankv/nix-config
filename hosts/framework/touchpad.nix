{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.framework-tool ];

  powerManagement.resumeCommands = ''
    ${pkgs.systemd}/bin/systemctl --no-block start framework-touchpad.service
  '';

  systemd.services.framework-touchpad = {
    description = "Configure Framework haptic touchpad";

    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = [
        "${pkgs.framework-tool}/bin/framework_tool --haptic-intensity 25"
        "${pkgs.framework-tool}/bin/framework_tool --click-force low"
      ];
    };
  };
}
