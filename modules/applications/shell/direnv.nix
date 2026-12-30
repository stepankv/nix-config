{ pkgs, dotfiles, ... }:

{
  xdg.configFile."direnv/direnv.toml".source = "${dotfiles}/direnv/direnv.toml";

  programs.direnv = {
    enable = true;
    package = pkgs.unstable.direnv;
    enableZshIntegration = true;
    nix-direnv = {
      enable = true;
      package = pkgs.unstable.nix-direnv;
    };
  };
}
