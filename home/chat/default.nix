{ pkgs, inputs, ... }:
{
  imports = [
#    ./discordo.nix
#    ./element.nix
    ./iamb.nix
#    ./vesktop.nix
  ];
  home.packages = with pkgs; [
    inputs.sable.packages.x86_64-linux.sable-desktop
  ];
}
