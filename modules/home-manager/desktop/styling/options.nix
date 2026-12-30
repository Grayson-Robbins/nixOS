{ lib, ... }:
let
  themes = [
    "default"
  ];
in
{
  options.home.desktop.theme = lib.mkOption {
    type = lib.types.enum themes;
    default = "default";
    description = "The selected desktop theme.";
  };
}
