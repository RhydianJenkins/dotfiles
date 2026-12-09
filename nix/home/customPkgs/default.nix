{
  apix,
  pkgs-unstable,
  system,
}:
final: prev: {
  apix = apix.packages.${system}.default;
  strongbox = final.callPackage ./strongbox.nix { };
  unstable = pkgs-unstable;
  wiresteward = final.callPackage ./wiresteward.nix { };
}
