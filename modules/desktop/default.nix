{ pkgs, ... }:

let
  sddmTheme = {
    flavor = "mocha";
    accent = "mauve";
    clockEnabled = true;
  };
in
{
  imports = [
    ./input-method.nix
  ];

  # SDDM は wayland.enable を立てないと X11 で起動しようとする
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-${sddmTheme.flavor}-${sddmTheme.accent}";

    # nixpkgs はテーマが breeze のときしかカーソルテーマを指定しない
    settings.Theme.CursorTheme = "Simp1e";
  };

  services.desktopManager.plasma6.enable = true;

  services.displayManager.defaultSession = "plasma";

  fonts.packages = with pkgs; [
    meslo-lg
  ];

  environment.systemPackages = with pkgs; [
    (catppuccin-sddm.override sddmTheme)
    bitwarden-desktop
    conky
    ghostty
    firefox
    simp1e-cursors
  ];
}
