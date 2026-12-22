{ pkgs, inputs, ... }:
{
  services = {
    blueman.enable = true;
    bnm.enable = true;
    openssh.enable = true;
    tlp.enable = true;
    fwupd.enable = true;
    desktopManager.cosmic.enable = true;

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

    ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;
#      rocmOverrideGfx = "11.5.2";
      loadModels = [ 
        "gemma4:12b"
        "qwen2.5-coder:1.5b" 
      ];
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
}
