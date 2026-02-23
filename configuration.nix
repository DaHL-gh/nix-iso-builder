{ pkgs, ... }:
{
  # Поддержка Flakes внутри самого LiveCD
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    htop
    parted
  ];

  services.openssh.enable = true;

  networking.networkmanager.enable = true;
  networking.wireless.enable = true; # Используем NM вместо wpa_supplicant

  services.getty.autologinUser = "nixos";

  time.timeZone = "Europe/Yekaterinburg";
  i18n.defaultLocale = "en_US.UTF-8";

  isoImage.squashfsCompression = "zstd";
}
