{ config, pkgs, ... }:

{
  imports = [
    ../cli
    ../shell/tmux.nix
    ../shell/zsh.nix
  ];

  targets.genericLinux.enable = true;

  home = {
    username = "droid";
    homeDirectory = "/home/droid";
    stateVersion = "26.11";

    packages = with pkgs; [
        btop
        curl
        eza
        fastfetch
        fd
        ffmpeg
        fzf
        gping
        jq
        mosh
        ripgrep
        speedtest-cli
        tree
        iw
        uv
        wget
        fend
    ];
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.home-manager.enable = true;
}
