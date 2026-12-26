{ lib }:

let
  schema = import ./schema.nix { inherit lib; };

  sections = map import [
    ./advanced.nix
    ./appearance.nix
    ./browsing.nix
    ./general.nix
    ./other.nix
    ./passwords.nix
    ./privacy.nix
    ./search.nix
    ./tabs.nix
    ./toolbar.nix
  ];

  settings = lib.zipAttrsWith (
    name: definitions:
    assert lib.assertMsg (builtins.length definitions == 1) "Duplicate Orion setting: ${name}";
    builtins.head definitions
  ) sections;
in
{
  inherit schema;
  settings = schema.validate settings;
}
