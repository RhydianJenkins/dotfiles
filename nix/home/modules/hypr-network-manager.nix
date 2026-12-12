{ pkgs, ... }:

{
  home.packages = [ pkgs.hypr-network-manager ];

  home.file.".config/hypr-network-manager/config.json".text = builtins.toJSON {
    window_width = 420;
    window_height = 600;
    layer_shell_layer = "overlay";
    position = "bottom-left";
    layer_shell_margin_top = 8;
    layer_shell_margin_right = 8;
    layer_shell_margin_bottom = 48;
    layer_shell_margin_left = 8;
    log_level = "info";
    load_core_styles = true;
    scan_interval = 20;
    close_on_connect = true;
    show_bssid = false;
    show_frequency = true;
    show_band = false;
  };

  home.file.".config/hypr-network-manager/themes/catppuccin".source =
    "${pkgs.hypr-network-manager}/share/hypr-network-manager/themes/catppuccin";

  home.file.".config/hypr-network-manager/themes/base.css".text = ''
    @import url("catppuccin/tokens.css");
    @import url("catppuccin/overrides.css");
  '';
}
