{
  dotfiles,
  lib,
  pkgs,
  ...
}:

{
  home.file.".agents/skills".source = "${dotfiles}/ai/agents/skills";

  # Claude
  home.file.".claude/CLAUDE.md".source = "${dotfiles}/ai/AGENTS.md";
  home.file.".claude/skills".source = "${dotfiles}/ai/agents/skills";
  home.file.".claude/themes".source = "${dotfiles}/ai/claude/themes";

  # Codex
  home.file.".codex/AGENTS.md".source = "${dotfiles}/ai/AGENTS.md";
  home.file.".codex/themes/island-dark.tmTheme".source =
    "${dotfiles}/sublime/themes/island-dark.tmTheme";

  # Codex does not load rules from symlinks.
  # https://github.com/openai/codex/issues/16452
  home.activation.copyCodexRules = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run "${pkgs.coreutils}/bin/install" -D -m 0644 \
      "${dotfiles}/ai/codex/rules/custom.rules" \
      "$HOME/.codex/rules/custom.rules"
  '';
}
