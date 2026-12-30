{lib}:
let
  inherit (lib) mkOption types;
in
description:
  mkOption {
    type = types.bool;
    default = false;
    inherit description;
  }
