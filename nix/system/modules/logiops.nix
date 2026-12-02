{ ... }:

{
  # SUPERSEDED by OpenLogi (./openlogi.nix) - logid never diverted any of the
  # MX Master 4's special buttons/gestures on this unit, and OpenLogi provides
  # a real "Actions Ring" on Linux that logid has no equivalent for. Kept
  # here, disabled, in case OpenLogi doesn't pan out and this needs revisiting.
  #
  # logiops (logid) is an unofficial userspace driver for HID++ Logitech
  # devices. It unlocks the MX Master 4's "special" functionality on Linux:
  # SmartShift, HiRes scrolling, DPI, and remappable buttons/gestures
  # (Logitech Options+ doesn't exist for Linux).
  #
  # CID reference for the MX Master 4 gesture/thumb buttons, reverse engineered
  # by the community: https://github.com/PixlOne/logiops/issues/520
  services.logiops = {
    enable = false;

    config = {
      devices = [
        {
          name = "MX Master 4";

          dpi = 1600;

          smartshift = {
            on = true;
            threshold = 15;
          };

          hiresscroll = {
            on = true;
          };

          # TEMP DIAGNOSTIC LAYOUT: every known-special CID from the device's
          # own "remappable buttons" table (see `logid -v` output) is mapped to
          # a distinct, observable action. Press each physical special button
          # once and note which action fires (if any), then report back so we
          # can identify the real CID-to-button mapping on this unit before
          # settling on a final config.
          buttons = [
            # Back / forward side buttons -> browser back/forward
            # (cid 0x53 / 0x56 in hex; Nix has no hex integer literals)
            {
              cid = 83;
              action = {
                type = "Keypress";
                keys = [ "KEY_BACK" ];
              };
            }
            {
              cid = 86;
              action = {
                type = "Keypress";
                keys = [ "KEY_FORWARD" ];
              };
            }

            # cid 0xc3 -> plain click -> volume up
            {
              cid = 195;
              action = {
                type = "Keypress";
                keys = [ "KEY_VOLUMEUP" ];
              };
            }

            # cid 0xc4 (top button behind the wheel) -> plain click -> volume down
            {
              cid = 196;
              action = {
                type = "Keypress";
                keys = [ "KEY_VOLUMEDOWN" ];
              };
            }

            # cid 0xd7 (unidentified extra button) -> plain click -> mute toggle
            {
              cid = 215;
              action = {
                type = "Keypress";
                keys = [ "KEY_MUTE" ];
              };
            }

            # cid 0x1a0 (thumb rest click) -> plain click -> mic-mute toggle
            {
              cid = 416;
              action = {
                type = "Keypress";
                keys = [ "KEY_MICMUTE" ];
              };
            }
          ];
        }
      ];
    };
  };
}
