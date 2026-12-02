{ pkgsUnstable, ... }:

{
  # OpenLogi (github:AprilNEA/OpenLogi) - local-first alternative to Logitech
  # Options+. Supersedes services.logiops (logid) for the MX Master 4: it
  # also implements an actual "Actions Ring" radial menu on Linux (including
  # Hyprland), which logid has no equivalent for.
  #
  # Installed from nixpkgs-unstable (not yet in our pinned nixos-26.05), via
  # pkgsUnstable passed through specialArgs in flake.nix. The programs.openlogi
  # module itself is imported straight from nixpkgs-unstable in flake.nix too,
  # since it doesn't exist on nixos-26.05 yet.
  #
  # Unlike OpenLogi's own flake module, nixpkgs' copy only installs the
  # package + udev rules - it has no `launchAtLogin` option, so we wire up
  # the agent's user service ourselves below.
  #
  # Only the background agent autostarts here. The GUI (`openlogi-desktop`)
  # is installed but not auto-launched - run it manually to configure DPI,
  # SmartShift, button bindings, and the Actions Ring:
  #   openlogi-desktop
  #
  # Device-specific settings live in ~/.config/openlogi/config.toml (written
  # by the GUI/CLI, keyed by a device identity OpenLogi generates at runtime),
  # not here.
  programs.openlogi = {
    enable = true;
    package = pkgsUnstable.openlogi;
  };

  systemd.user.services.openlogi-agent = {
    description = "OpenLogi background agent";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${pkgsUnstable.openlogi}/bin/openlogi-agent";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };
}
