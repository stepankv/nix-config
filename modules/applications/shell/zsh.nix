{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";
    enableCompletion = false; # Completion freezing at startup session
    autosuggestion = {
      enable = true;
    };
    syntaxHighlighting = {
      enable = true;
    };
    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      extended = true;
      share = true;
    };
    # Disable switch to vi keybindings.
    # https://www.reddit.com/r/zsh/comments/p8ir7r/how_to_disable_vi_style_keybinds_in_zsh/
    defaultKeymap = "emacs";
    initContent = lib.optionalString pkgs.stdenv.hostPlatform.isLinux ''
      # Home and End in normal and application cursor modes.
      bindkey '\e[H' beginning-of-line
      bindkey '\e[F' end-of-line
      bindkey '\eOH' beginning-of-line
      bindkey '\eOF' end-of-line
      bindkey '\e[1;5D' backward-word
      bindkey '\e[1;5C' emacs-forward-word
    '';
    sessionVariables = config.home.sessionVariables;
  };
}
