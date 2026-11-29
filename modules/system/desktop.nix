{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:

let
  cfg = config.modules.system.desktop;
in
{
  options.modules.system.desktop.enable =
    lib.mkEnableOption "desktop environment (ly, niri, pipewire, portals)";

  config = lib.mkIf cfg.enable {
    services = {
      displayManager = {
        noctalia-greeter = {
          enable = true;
          passwordlessSyncUsers = [ "harsh" ];

          cursorTheme = {
            package = config.stylix.cursor.package;
            name = config.stylix.cursor.name;
          };

          settings.keyboard.layout = "us";
        };
      };

      xserver.xkb.layout = "us";

      libinput.enable = true;

      pipewire = {
        enable = true;
        pulse.enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        wireplumber.enable = true;
      };
    };

    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
      config = {
        umbriel = {
          default = [
            "umbriel"
            "gtk"
          ];
          "org.freedesktop.impl.portal.FileChooser" = [
            "luciole"
            "gtk"
          ];
          "org.freedesktop.impl.portal.Secret" = [ "oo7-portal" ];
        };
      };
    };

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
      _JAVA_AWT_WM_NONREPARENTING = "1";
    };
  };
}
