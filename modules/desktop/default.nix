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
  };

  services.displayManager.defaultSession = "hyprland";

  programs.hyprland.enable = true;
  programs.sway.enable = true;

  fonts.packages = with pkgs; [
    meslo-lg
  ];

  environment.systemPackages = with pkgs; [
    ghostty
    firefox
  ];
}
