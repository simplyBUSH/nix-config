{ pkgs, ... }:

let
  accent = "#FFFF00";
in
{
  imports = [ 
    ./hardware-configuration.nix
  ];

  home-manager.extraSpecialArgs = { inherit accent; };

  environment.systemPackages = with pkgs; [
    efibootmgr
    refind
    nh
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
    interfaces.enp7s0.wakeOnLan.enable = true;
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
  };

  services = {
    blueman.enable = true;
    bnm.enable = true;
    desktopManager.cosmic.enable = true;
    openssh.enable = true;
    tlp.enable = true;
    fwupd.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --background matrix --remember --cmd start-cosmic";
          user = "greeter";
        };
      };
    };

    keyd = {
      enable = true; 
      keyboards = {
        default = {
          ids = [ "*" ]; 
          settings = {
            main = {
              capslock = "leftmeta";
            };
          };
        };
      };
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    tailscale = {
      enable = true;
      extraSetFlags = [ "--operator=bush" ];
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
