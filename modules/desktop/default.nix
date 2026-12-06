{ pkgs, ... }:

{
  imports = [
    ./input-method.nix
  ];

  services.displayManager.sddm.enable = true;

  services.desktopManager.plasma6.enable = true;

  services.displayManager.defaultSession = "plasma";

  fonts.packages = with pkgs; [
    meslo-lg
  ];

  environment.systemPackages = with pkgs; [
    bitwarden-desktop
    conky
    ghostty
    firefox
  ];
}
