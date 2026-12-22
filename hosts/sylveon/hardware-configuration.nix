{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot = {
    initrd = {
      availableKernelModules = [ "nvme" "xhci_pci" "thunderbolt" ];
      kernelModules = [ "usbhid" "hid_generic" "cpuid" ];
      luks.devices = {
      "luks-b24e5774-997e-4342-91db-44e1baa571bc" = {
        device = "/dev/disk/by-uuid/b24e5774-997e-4342-91db-44e1baa571bc";
        crypttabExtraOpts = [ "tpm2-device=auto" ];
      };
      "luks-8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e" = {
        device = "/dev/disk/by-uuid/8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e";
        crypttabExtraOpts = [ "tpm2-device=auto" ];
        };
      };
    };

    kernelPackages = pkgs.linuxPackages_zen;
    kernelParams = [ "iommu=pt" "amd_iommu=on" ];
    kernel.sysctl = { "vm.swappiness" = 180; };
    kernelModules = [ "kvm-amd" ];

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
    
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = lib.mkForce false;
    };

    resumeDevice = "/dev/mapper/luks-8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e";
    extraModulePackages = [ ];
  };

  fileSystems."/" =
    { device = "/dev/mapper/luks-b24e5774-997e-4342-91db-44e1baa571bc";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/2F8E-1814";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/6BBB-B020";
    fsType = "exfat";
    options = [
      "nofail"
      "x-systemd.automount"
      "uid=1000"
      "gid=100"
      "umask=022"
      "user"
      ];
    };

  swapDevices =
    [ { device = "/dev/mapper/luks-8868b2c2-5d73-48a1-b8ad-f95b4c8cf34e"; }
    ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
