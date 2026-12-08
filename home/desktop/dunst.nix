{ pkgs, accent, ... }:
{
  home.packages = with pkgs; [
    jq
    libnotify
  ];

  services.dunst = {
    enable = true;
    settings = {
      global = {
        monitor = 0;
        follow = "none";
        layer = "overlay";
        origin = "top-right";
        offset = "(8, 6)";
        width = 308;
        height = "(0, 300)";
        notification_limit = 5;

        corner_radius = 12;
        padding = 12;
        horizontal_padding = 12;
        text_icon_padding = 10;
        gap_size = 8;
        frame_width = 1;
        separator_height = 1;
        separator_color = "#ffffff1f";

        progress_bar = true;
        progress_bar_height = 6;
        progress_bar_frame_width = 0;
        progress_bar_corner_radius = 4;
        highlight = "${accent}";

        font = "Sans 10";
        markup = "full";
        format = "<span foreground='${accent}' weight='bold' size='small'>%a</span>\\n<b>%s</b>\\n%b";
        alignment = "left";
        vertical_alignment = "center";
        ellipsize = "middle";
        stack_duplicates = true;
        show_indicators = true;

        enable_recursive_icon_lookup = true;
        icon_position = "left";
        min_icon_size = 24;
        max_icon_size = 48;

        sticky_history = true;
        history_length = 20;

        mouse_left_click = "close_current";
        mouse_middle_click = "do_action, close_current";
        mouse_right_click = "close_all";
      };

      urgency_low = {
        background = "#1e1e1e99";
        foreground = "#ffffffcc";
        frame_color = "#ffffff14";
        timeout = 3;
      };

      urgency_normal = {
        background = "#1e1e1e99";
        foreground = "#ffffff";
        frame_color = "#ffffff14";
        timeout = 3;
      };

      urgency_critical = {
        background = "#1e1e1e99";
        foreground = "#ffffff";
        frame_color = "${accent}";
        timeout = 0;
      };

      silent_mode = {
        summary = "*";
        skip_display = true;
        enabled = false;
      };
    };
  };
}
