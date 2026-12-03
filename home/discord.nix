{config, pkgs, ...}:

{
  services.flatpak = {
    # Vesktop
    packages = [ "dev.vencord.Vesktop" ];
  };
}

