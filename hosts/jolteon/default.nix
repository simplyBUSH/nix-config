{ pkgs, ... }:

let
  accent = "#FFFF00";
in
{
  imports = [ 
    ./hardware-configuration.nix
    ./services.nix
  ];

  home-manager.extraSpecialArgs = { inherit accent; };

  environment.systemPackages = with pkgs; [
    efibootmgr
    android-tools
    refind
    nh
    pciutils
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.11";

  networking = {
    hostName = "jolteon";
    networkmanager = { enable = true; };
    firewall.trustedInterfaces = [ "tailscale0" ];
    firewall.allowedTCPPorts = [ 54321 ];
  };

  users.users.bush = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "input" "uinput" "render"];
    home = "/home/bush";
    shell = pkgs.zsh;
  };

  i18n.defaultLocale = "en_US.UTF-8";
  time.timeZone = "Europe/Warsaw";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  security = {
    sudo.wheelNeedsPassword = false;
  };


  programs ={
    dconf.enable = true;
    steam.enable = true;
    xwayland.enable = true;
    zsh.enable = true;
    hyprland ={
      enable = true;
      xwayland.enable = true;
    };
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

  boot = {
    kernelPackages = pkgs.linuxPackages_zen;
    kernelParams = [ "usbcore.autosuspend=-1" ];
    initrd.kernelModules = [ "usbhid" "hid_generic" "amdgpu" "cpuid"];
    kernel.sysctl = { "vm.swappiness" = 180; };


    loader = {
      efi.canTouchEfiVariables = false;
      systemd-boot.enable = true;
    };
  };
}
