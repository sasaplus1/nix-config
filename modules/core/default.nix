{ ... }:

{
  imports = [
    ./nix-settings.nix
    ./nixpkgs.nix
    ./users.nix
    ./openssh.nix
    ./locale.nix
    ./packages.nix
  ];
}
