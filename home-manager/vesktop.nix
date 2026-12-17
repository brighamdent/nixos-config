{ config, pkgs, ... }:
{
  programs.vesktop = {
    enable = true;
    package = pkgs.unstablePkgs.vesktop;
    vencord.settings = {
      enabledThemes = [ "wal.css" ];
      transparent = true;
    };
  };

  xdg.configFile."vesktop/themes/wal.css".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/vesktop.css";
}
