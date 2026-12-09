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
    # Plasma のユーザー設定は Nix で持たず、初期値を手で一度だけ書き込む
    (writeShellApplication {
      name = "plasma-defaults";
      runtimeInputs = with kdePackages; [
        kconfig
        plasma-workspace
      ];
      # Plasma のログイン処理は plasma-localerc の LANGUAGE を読む
      text = ''
        plasma-apply-lookandfeel --apply org.kde.breezedark.desktop
        kwriteconfig6 --file plasma-localerc --group Translations --key LANGUAGE ja
      '';
    })
    bitwarden-desktop
    conky
    ghostty
    firefox
  ];
}
