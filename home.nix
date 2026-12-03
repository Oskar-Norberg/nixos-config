{ config, pkgs, ... }:

{
  home.username = "ringo";
  home.homeDirectory = "/home/ringo";
  home.stateVersion = "26.05"; # Please read the comment before changing.

  imports = [
    ./helpers/unfree.nix

    # ./home/utilities.nix
    ./home/recording.nix

    ./home/audio.nix
    ./home/video.nix
  
    ./home/backgrounds.nix

    ./home/desktop.nix

    ./home/sh.nix
    ./home/git.nix
    ./home/editors.nix
    ./home/browser.nix

    ./home/games.nix
    ./home/dxvk.nix
    ./home/discord.nix
    ./home/spotify.nix

    ./home/bottles.nix

    ./home/photography.nix

    ./home/networking.nix
    ./home/backups.nix
  ];

  services.flatpak = {
    enable = true;
    update.onActivation = true;
  };

  programs.home-manager.enable = true;
}
