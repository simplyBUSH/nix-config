{ pkgs, lib, osConfig ? null, ... }:
let
  isLaptop = (osConfig != null) && (osConfig.networking.hostName == "sylveon");

  batteryWidget = ''
    (box :orientation "horizontal"
         :space-evenly false
         :valign "center"
      (label :class "battery-icon"
             :text "''${EWW_BATTERY.BAT1.capacity < 20 ? bat_icons.bat0 :
                      EWW_BATTERY.BAT1.capacity < 40 ? bat_icons.bat1 :
                      EWW_BATTERY.BAT1.capacity < 60 ? bat_icons.bat2 :
                      EWW_BATTERY.BAT1.capacity < 80 ? bat_icons.bat3 :
                                                       bat_icons.bat4}")
      (label :class "battery-arrow"
             :text "''${EWW_BATTERY.BAT1.status == 'Charging' ? '' :
                      EWW_BATTERY.BAT1.status == 'Discharging' ? '' : '-'}")
      (label :class "battery-text"
             :xalign 0
             :text "''${EWW_BATTERY.BAT1.capacity}%"))
  '';
in
{
  programs.eww = {
    enable = true;
    package = pkgs.eww;

    yuckConfig = builtins.replaceStrings
      [ ";;BATTERY_WIDGET;;" ]
      [ (lib.optionalString isLaptop batteryWidget) ]
      (builtins.readFile ./eww/eww.yuck);

    scssConfig = builtins.readFile ./eww/eww.scss;
  };
}
