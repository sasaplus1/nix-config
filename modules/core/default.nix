{ lib, pkgs, ... }:

{
  # nixos-rebuild --flake を使うために必要
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # 世代を消さないと nix store は増える一方になる
  # persistent は既定で true なので、止めていた間の分は次回の起動で走る
  nix.gc = {
    automatic = true;
    dates = "weekly";

    # 現行世代は --delete-older-than の対象にならない
    options = "--delete-older-than 30d";
  };

  nixpkgs.config.allowUnfreePredicate = import ../../lib/allow-unfree.nix lib;

  # hashedPasswordFile を activation ごとに読み直させる
  # true だとアカウント作成時にしか読まれず、置き忘れると復旧できない
  # root は宣言しないため ! になる。sudo で代用する
  users.mutableUsers = false;

  users.users.sasaplus1 = {
    isNormalUser = true;

    # sudo を使うために必要
    extraGroups = [ "wheel" ];

    # mkpasswd の出力を1行だけ書いたファイルを root:root 600 で置く
    # nix store に載らないのでリポジトリでは管理しない
    hashedPasswordFile = "/etc/passwords/sasaplus1";

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE3xF/76yF5V3td1/GHjUInjQ8TJ/Q4evH+l2u0w/LtJ"
    ];
  };

  services.openssh.enable = true;

  services.envfs.enable = true;

  # NTP は services.timesyncd が既定で有効
  time.timeZone = "Asia/Tokyo";

  i18n.defaultLocale = "ja_JP.UTF-8";

  console.keyMap = "jp106";

  # curl は NixOS が必ず入れるが、依存していることを明示しておく
  environment.systemPackages = with pkgs; [
    git
    curl
    gnumake
  ];

  programs.vim = {
    enable = true;
    defaultEditor = true;
  };
}
