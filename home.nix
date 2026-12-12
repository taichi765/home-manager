{
  pkgs,
  config,
  yagiu,
  ...
}:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (pkgs.lib.getName pkg) [
      "clion"
      "vscode"
      "chatgpt"
      "chatgpt-primary-runtime"
    ];
  nixpkgs.config.permittedInsecurePackages = [
    "clion-2026.2.4.1"
  ];

  home.username = "taichi510";
  home.homeDirectory = "/home/taichi510";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05";

  imports = [
    ./git.nix
    ./fcitx5.nix
  ];

  home.packages = [
    # Tools
    pkgs.ripgrep
    pkgs.tokei
    pkgs.just
    pkgs.gh
    pkgs.btop
    pkgs.glow
    # pkgs.mise: not latest version at 2026/10/25
    pkgs.usage
    pkgs.github-linguist
    # yagiu.packages.${pkgs.system}.default: go version doesn't match at 2026/11/30
    pkgs.cargo-insta
    pkgs.cargo-udeps
    # pkgs.cargo-llvm-cov: tests failed at 2026/10/25
    pkgs.cargo-generate
    pkgs.cargo-flamegraph
    pkgs.cargo-binstall
    pkgs.cargo-expand
    pkgs.sqlx-cli
    pkgs.lazygit
    pkgs.wine
    pkgs.winetricks
    pkgs.sccache
    pkgs.git-sizer
    pkgs.actionlint
    # pkgs.gearlever: install failed at 2026/11/20
    pkgs.qdirstat
    # pkgs.activitywatch: 2026/12/02時点で最新でない
    pkgs.google-clasp
    pkgs.ffmpeg

    # Languages, LSPs
    pkgs.gopls
    pkgs.vscode-json-languageserver
    pkgs.go
    pkgs.nixd
    pkgs.nixfmt
    pkgs.just-lsp
    pkgs.tombi
    pkgs.rustup
    pkgs.bash-language-server
    pkgs.clang
    pkgs.uv
    pkgs.ruff
    pkgs.ty
    pkgs.nodejs_26
    pkgs.vscode-html-languageserver

    # Terminal, Editor
    pkgs.zellij
    pkgs.alacritty
    pkgs.helix
    pkgs.zed-editor
    pkgs.clion

    # GUI
    pkgs.krita
    # pkgs.musescore 2026/11/16時点で再生ボタンが表示されていなかったのでAppImageを使う
    pkgs.localsend
    pkgs.thunderbird
    pkgs.gimp
    pkgs.inkscape

    # Fonts
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.ubuntu-mono
    pkgs.jetbrains-mono
    pkgs.d2coding

    # LLM
    pkgs.codex
    pkgs.chatgpt
    pkgs.qwen-code
    pkgs.opencode
  ];

  home.file = {
    ".config/alacritty/alacritty.toml".source = configs/alacritty/alacritty.toml;
    ".config/helix/config.toml".source = configs/helix/config.toml;
    ".config/helix/languages.toml".source = configs/helix/languages.toml;
    ".config/zellij/config.kdl".source = configs/zellij/config.kdl;
    ".bashrc".source = configs/bash/.bashrc;
    ".bash_aliases".source = configs/bash/.bash_aliases;
    ".config/nix/nix.conf".source = configs/nix/nix.conf;
    ".config/fontconfig/fonts.conf".source = configs/fontconfig/fonts.conf;
    ".config/gh/config.yml".source = configs/gh/config.yml;
    ".config/lazygit/config.yml".source = configs/lazygit/config.yml;
    ".config/ripgrep/ripgreprc".source = configs/ripgrep/ripgreprc;
    ".config/bash/set_ps1.sh".source = configs/bash/set_ps1.sh;
    ".inputrc".source = configs/bash/inputrc;
  };

  xdg.autostart = {
    enable = true;
    entries = [ configs/activitywatch/aw-qt.desktop ];
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/taichi765/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "hx";
    RIPGREP_CONFIG_PATH = "${config.xdg.configHome}/ripgrep/ripgreprc";
    SCCACHE_CACHE_SIZE = "16G";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.vscode = {
    enable = true;
  };

  services.gnome-keyring.enable = true;
  services.ollama = {
    enable = true;
  };

  # Enable GPU (see https://nix-community.github.io/home-manager/usage/gpu-non-nixos.html#sec-usage-gpu-non-nixos)
  targets.genericLinux = {
    enable = true;
  };

  fonts.fontconfig.enable = true;
}
