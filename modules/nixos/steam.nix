{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    extraPackages = [ pkgs.hidapi ];
  };

  programs.gamemode.enable = true;
}
