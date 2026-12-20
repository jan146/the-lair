{ config, pkgs, ... }:
{
  services.minecraft-server = {
    enable = true;
    eula = true;
    package = pkgs.papermcServers.papermc-26_3;
    openFirewall = true;
    dataDir = "${config.hddDir}/mc";
    declarative = true;
    serverProperties = {
      difficulty = 2;
      gamemode = 0;
      max-players = 10;
      white-list = false;
      allow-cheats = false;
    };
    # jvmOpts = "-Xms2048M -Xmx2048M";
  };
}
