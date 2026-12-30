# Compatibility shim so this flake can be used from non-flake Nix (see issue #68).
#
# Wraps the flake with flake-compat (https://github.com/NixOS/flake-compat),
# pinned to a fixed commit, so `import` and `nix-build -A ...` work on this
# source tree without enabling the flakes experimental feature.
#
# Examples:
#   nix-build ./default.nix -A packages.x86_64-linux.whoosh
#   (import <src>).packages.x86_64-linux.whoosh
#   (import <src>).legacyPackages.x86_64-linux.homeManagerModules.default
let
  flake-compat = builtins.fetchTarball {
    url = "https://github.com/NixOS/flake-compat/archive/5edf11c44bc78a0d334f6334cdaf7d60d732daab.tar.gz";
    sha256 = "sha256-vNpUSpF5Nuw8xvDLj2KCwwksIbjua2LZCqhV1LNRDns=";
  };
in
(import flake-compat { src = ./.; }).defaultNix
