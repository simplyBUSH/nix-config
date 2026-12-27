{ pkgs, lib, osConfig, ... }:
{
  imports = [
    ./eww.nix
    ./dunst.nix
    ./hyprland.nix
    ./hyprlock.nix
    ./wofi.nix
  ] ++ lib.optionals (osConfig.networking.hostName == "sylveon") [
    ./hypridle.nix
  ];

  home.packages = with pkgs; [
    swaybg
    grimblast
    hyprpicker
    cosmic-files
  ];
}
