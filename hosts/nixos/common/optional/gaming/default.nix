# Gaming configuration
{
  lib,
  config,
  pkgs,
  ...
}: {
  # Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Gamemode for performance optimization
  programs.gamemode = {
    enable = true;
    enableRenice = true;
  };

  # Gaming packages
  environment.systemPackages = with pkgs; [
    mangohud # Performance overlay
    gamescope # Micro-compositor for games
    protonup-qt # Proton-GE manager
    lutris # Game launcher
    heroic # Epic/GOG launcher
  ];

  # 32-bit support for games
  hardware.opengl.driSupport32Bit = true;
  hardware.pulseaudio.support32Bit = true;
}

