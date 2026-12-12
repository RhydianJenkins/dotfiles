{
  apix,
  pkgs-unstable,
  system,
}:
final: prev: {
  apix = apix.packages.${system}.default;
  hypr-network-manager = final.callPackage ./hypr-network-manager.nix { };
  strongbox = final.callPackage ./strongbox.nix { };
  unstable = pkgs-unstable;
  wiresteward = final.callPackage ./wiresteward.nix { };
}
