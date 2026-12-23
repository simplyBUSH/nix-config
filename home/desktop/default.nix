{ pkgs, ... }:
{
  imports = [
    ./eww.nix
    ./hypridle.nix
    ./dunst.nix
    ./hyprland.nix
    ./hyprlock.nix
    ./wofi.nix
#    ./sway.nix
  ];

  home.packages = with pkgs; [
    swaybg
    grimblast
    hyprpicker
    cosmic-files
  ];
}
