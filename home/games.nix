{config, pkgs, ...}:

{
  allowedUnfreePackages = [
    "steam-unwrapped"
    "steam-run"
    "steam"
  ];

  home.packages = with pkgs; [
    deadlock-mod-manager
    r2modman
    waywall
    ninjabrain-bot

    temurin-bin-21
  ];

    programs.prismlauncher = {
    enable = true;
    package = pkgs.prismlauncher.override {
      jdks = with pkgs; [
        temurin-bin-8
        temurin-bin-17
        temurin-bin-21
        temurin-bin-25
      ];
      additionalLibs = with pkgs; [
        libxkbcommon
      ];
    };
  };
}
