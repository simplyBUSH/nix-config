{ pkgs, inputs, ... }:

let
  accent = "#7B97A3";
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  home-manager.extraSpecialArgs = { inherit accent; };

  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "8h";
  };

  environment.systemPackages = with pkgs; [
    android-tools
    brightnessctl
    efibootmgr
    nh
    pciutils
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";

  virtualisation.docker.enable = true;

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
#    pam.howdy.enable = true;
    pam.services.hyprlock = {};
#    pam.services.greetd.howdy.enable = false;
#    pam.services.login.howdy.enable = false;
    sudo.wheelNeedsPassword = false;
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

  services = {
    blueman.enable = true;
    bnm.enable = true;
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
          command = "${pkgs.tuigreet}/bin/tuigreet --time --background matrix --remember --cmd start-hyprland";
          user = "greeter";
        };
      };
    };

    howdy = {
      enable = false;
      control = "sufficient";
      settings.video.dark_threshold = 85;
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

    logind.settings.Login = {
      HandleLidSwitch = "suspend-then-hibernate";
      HandleLidSwitchExternalPower = "suspend-then-hibernate";
      HandlePowerKey = "ignore";
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    udev.packages = with pkgs; [
      platformio-core.udev
      brightnessctl
    ];

    tailscale = {
      enable = true;
      extraSetFlags = [ "--operator=bush" ];
    };
  };

  hardware = {
    enableRedistributableFirmware = true;
    cpu.amd.updateMicrocode = true;

    amd-npu = {
      enable = false;
      enableNPU = false;
      enableLemonade = false;
      gpuTarget = "gfx1152";
      lemonade.user = "bush";
    };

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
    initrd.kernelModules = [ "usbhid" "hid_generic" "cpuid" ];
    initrd.luks.devices."luks-8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e".device = "/dev/disk/by-uuid/8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e";
    kernel.sysctl = { "vm.swappiness" = 180; };
    kernelPackages = pkgs.linuxPackages_zen;
    kernelParams = [ "iommu=pt" "amd_iommu=on" ];
    
    resumeDevice = "/dev/mapper/luks-8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e";

    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
  };
 }
