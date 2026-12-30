{ pkgs, ... }:

{
  home.packages = [ pkgs.unstable.rustup ];

  home.sessionPath = [
    "$HOME/.cargo/bin"
  ];
}
