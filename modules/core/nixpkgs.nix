{ lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate = import ../../lib/allow-unfree.nix lib;
}
