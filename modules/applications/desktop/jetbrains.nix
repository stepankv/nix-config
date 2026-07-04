{ pkgs, ... }:
{
  home.packages = with pkgs.unstable; [
    intellij-idea
  ];
}
