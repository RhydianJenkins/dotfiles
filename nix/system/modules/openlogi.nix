{ pkgs, ... }:

{
  # OpenLogi (github:AprilNEA/OpenLogi) replaces Logitech Options+ for the
  # MX Master 4. It also replaces services.logiops (logid), since it has a
  # working "Actions Ring" radial menu on Hyprland and logid does not.
  #
  # Per-device settings live in ~/.config/openlogi/config.toml, written by
  # the GUI/CLI - not managed here.
  programs.openlogi = {
    enable = true;
    package = pkgs.openlogi;
  };

  systemd.user.services.openlogi-agent = {
    description = "OpenLogi background agent";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];

    # needed for hyprland screenshots
    path = [
      pkgs.grim
      pkgs.slurp
      pkgs.wl-clipboard
    ];

    # nixpkgs' module only installs the package and udev rules, no
    # launchAtLogin option, so we start the agent ourselves below.
    serviceConfig = {
      ExecStart = "${pkgs.openlogi}/bin/openlogi-agent";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };
}
