{pkgs, ...}: {
  programs.vscode = {
    enable = true;
    mutableExtensionsDir = false;
    profiles.default.enableMcpIntegration = true;
    profiles.default.enableExtensionUpdateCheck = false;
    profiles.default.enableUpdateCheck = false;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      alefragnani.project-manager
      catppuccin.catppuccin-vsc
      github.vscode-github-actions
      golang.go
      bbenoist.nix
      jnoortheen.nix-ide
      hashicorp.terraform
      ms-python.python
      # asdine.cue
      timonwong.shellcheck
      mkhl.direnv
      # github.copilot-chat
    ];
    profiles.default.userSettings = {
      security.workspace.trust.enabled = false;
      workbench = {
        sideBar.location = "right";
        colorTheme = "Catppuccin Mocha";
      };
      editor = {
        renderWhitespace = "boundary";
        wordWrap = "on";
        fontFamily = "'FantasqueSansM Nerd Font'";
        fontSize = 18;
        fontLigatures = true;
        cursorSmoothCaretAnimation = "on";
      };
      terminal.integrated = {
        fontFamily = "'FantasqueSansMono Nerd Font Mono'";
        fontSize = 18;
      };
      files.trimTrailingWhitespace = true;
      "[terraform]"."editor.tabSize" = 2;
      "[javascript]"."editor.tabSize" = 2;
      "[html]"."editor.tabSize" = 2;
      "[json]"."editor.tabSize" = 2;
      "[yaml]"."editor.tabSize" = 2;
      "[nix]"."editor.tabSize" = 2;
      "[lua]"."editor.tabSize" = 2;
      projectManager.git.baseFolders = [
        "~/spaghetti"
      ];
      github.copilot.enable = {
        "*" = false;
        "plaintext" = false;
        "markdown" = false;
      };
    };
  };
}
