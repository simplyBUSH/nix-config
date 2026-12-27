{ pkgs, inputs, ... }:
{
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

    ollama = {
      enable = false;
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

    tailscale = {
      enable = true;
      extraSetFlags = [ "--operator=bush" ];
    };
  };
}
