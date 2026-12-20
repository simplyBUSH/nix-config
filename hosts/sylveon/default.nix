{ pkgs, inputs, ... }:

let
  accent = "#FB8CB1";
in
{
  imports = [
    ./hardware-configuration.nix
    ./services.nix
    ./virtualisation.nix
  ];

  home-manager.extraSpecialArgs = { inherit accent; };

  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "1h";
  };

  environment.systemPackages = with pkgs; [
    android-tools
    brightnessctl
    efibootmgr
    nh
    pciutils
    sbctl
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";

  networking = {
    hostName = "sylveon";
    networkmanager = { enable = true; };
    firewall.trustedInterfaces = [ "tailscale0" ];
    firewall.allowedTCPPorts = [ 54321 ];
  };

  users.users.bush = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "input" "uinput" "render" "docker"];
    home = "/home/bush";
    shell = pkgs.zsh;
  };

  i18n.defaultLocale = "en_US.UTF-8";
  time.timeZone = "Europe/Warsaw";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  security = {
    pam.services.hyprlock = {};
    sudo.wheelNeedsPassword = false;
    tpm2.enable = true;
  };

  programs = {
    dconf.enable = true;
    hyprland ={
      enable = true;
      xwayland.enable = true;
    };
    steam.enable = true;
    xwayland.enable = true;
    zsh.enable = true;
  };

  hardware = {
    enableRedistributableFirmware = true;
    cpu.amd.updateMicrocode = true;

    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };

    uinput.enable = true;
  };

  zramSwap = {
    enable = true;
    memoryPercent = 100;
    algorithm = "zstd";
    priority = 100;
  };
 }
