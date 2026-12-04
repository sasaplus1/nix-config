{ config, pkgs, ... }:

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
  # plasma6 モジュールが立てていたので、外した後は自分で指定する
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-${sddmTheme.flavor}-${sddmTheme.accent}";

    # nixpkgs はテーマが breeze のときしかカーソルテーマを指定しない
    settings.Theme.CursorTheme = "Simp1e";
  };

  services.displayManager.defaultSession = "sway";

  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
  };

  # Sway は services.xserver.xkb を読まない
  # 既定の /etc/sway/config が config.d を include するので、そこへホストの値を流す
  environment.etc."sway/config.d/keyboard.conf".text = with config.services.xserver.xkb; ''
    input type:keyboard {
      xkb_layout ${layout}
      xkb_model ${model}
    }
  '';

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
    waybar
  ];
}
