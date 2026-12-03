{ pkgs, ... }:

{
  imports = [
    ./input-method.nix
  ];

  # SDDM は wayland.enable を立てないと X11 で起動しようとする
  # plasma6 モジュールが立てていたので、外した後は自分で指定する
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    # nixpkgs はテーマが breeze のときしかカーソルテーマを指定しない
    settings.Theme.CursorTheme = "Simp1e";
  };

  services.displayManager.defaultSession = "sway";

  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
  };

  fonts.packages = with pkgs; [
    meslo-lg
  ];

  environment.systemPackages = with pkgs; [
    conky
    ghostty
    firefox
    simp1e-cursors
    waybar
  ];
}
