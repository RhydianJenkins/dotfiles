{
  stdenv,
  fetchFromGitHub,
  lib,
  meson,
  ninja,
  pkg-config,
  vala,
  glib,
  gtk4,
  gtk4-layer-shell,
  json-glib,
  networkmanager,
  wrapGAppsHook4,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "hypr-network-manager";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "hypr-nm";
    repo = "hypr-network-manager";
    tag = "v${finalAttrs.version}";
    hash = "sha256-++W1EtZUvbRLyRF4IiU2N7m5TcP1t4ZMCTM65Pg15kA=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    vala
    wrapGAppsHook4
  ];

  buildInputs = [
    glib
    gtk4
    gtk4-layer-shell
    json-glib
    networkmanager
  ];

  # The app's own installer (scripts/install.sh) is the thing that normally
  # copies the bundled default config and themes alongside the binary; meson
  # itself only knows about the vala sources. Ship them under $out/share so
  # the home-manager module can symlink whichever pieces it wants into
  # ~/.config/hypr-network-manager.
  postInstall = ''
    mkdir -p $out/share/hypr-network-manager
    cp -r $src/dotfiles/hypr-network-manager/themes $out/share/hypr-network-manager/themes
    cp $src/dotfiles/hypr-network-manager/config.json $out/share/hypr-network-manager/config.json
  '';

  meta = {
    description = "Themeable network manager applet for Hyprland";
    homepage = "https://github.com/hypr-nm/hypr-network-manager";
    license = lib.licenses.gpl3Only;
    mainProgram = "hypr-network-manager";
    platforms = [ "x86_64-linux" ];
  };
})
