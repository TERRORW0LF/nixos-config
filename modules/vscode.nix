{ pkgs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  extensions =
    (import (
      builtins.fetchGit {
        url = "https://github.com/nix-community/nix-vscode-extensions";
        rev = "f70f0cb9134062b89c8c83e03ce5ad88691db877";
      }
    )).extensions.${system};
  extensionsList =
    with extensions.vscode-marketplace-release;
    [
      mkhl.direnv
      gitlab.gitlab-workflow
      jnoortheen.nix-ide
      ms-python.python
      ms-toolsai.jupyter
      rust-lang.rust-analyzer
      llvm-vs-code-extensions.vscode-clangd
      ms-vscode.cmake-tools
      dart-code.flutter
      dart-code.dart-code
      oracle.oracle-java
      myriad-dreamin.tinymist
      zezombye.overpy
      pkief.material-icon-theme
      eamodio.gitlens
      ms-vscode.hexeditor
    ]
    ++ [
      # For extensions that don't work with nix-vscode-extensions
      pkgs.vscode-extensions.vadimcn.vscode-lldb
    ];
in
pkgs.vscode-with-extensions.override {
  vscode = pkgs.vscodium;
  vscodeExtensions = extensionsList;
}
