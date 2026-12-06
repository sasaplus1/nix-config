{ config, lib, pkgs, ... }:

{
  imports = [
    ./disk-config.nix
    ./hardware-configuration.nix

    ../../modules/core
    ../../modules/desktop
  ];

  boot.loader.systemd-boot.enable = true;

  # Apple のファームウェアは NVRAM のエントリを見ずに ESP を走査するので
  # EFI 変数は触らず、bootctl が置く EFI/BOOT/BOOTX64.EFI から起動させる
  boot.loader.efi.canTouchEfiVariables = false;

  # 内蔵 Wi-Fi は BCM4360 で、カーネル同梱の brcmfmac では動かない
  # 有線ポートがないので入れないとインストール後に何も繋がらない
  boot.initrd.kernelModules = [ "wl" ];
  boot.kernelModules = [ "wl" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];

  # broadcom_sta は insecure 扱いになることがあるため
  nixpkgs.config.allowInsecurePredicate =
    pkg: lib.getName pkg == "broadcom-sta";

  networking.networkmanager.enable = true;
  users.users.sasaplus1.extraGroups = [ "networkmanager" ];

  services.hardware.bolt.enable = true;

  # 内蔵キーボードは Apple の JIS 配列
  services.xserver.xkb.model = "apple";

  # libinput は内蔵トラックパッド (bcm5974) に限り natural scroll を既定で有効にする
  # KWin はデバイスを 10 進の vendor/product ID で区別する (05ac:025b)
  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "plasma-defaults-macbook";
      runtimeInputs = [ pkgs.kdePackages.kconfig ];
      text = ''
        kwriteconfig6 --file kcminputrc --group Libinput --group 1452 --group 603 --group bcm5974 \
          --key NaturalScroll --type bool false
      '';
    })
  ];

  networking.hostName = "macbook-pro-2013";

  system.stateVersion = "26.05";
}
