{
  lib,
  config,
  pkgs,
  inputs,
  users,
  ...
}:

let
  cfg = config.modules.system.desktop;
in
{
  options.modules.system.desktop.enable = lib.mkEnableOption "desktop, fonts and theming";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # desktop
      {
        services = {
          displayManager = {
            noctalia-greeter = {
              enable = true;
              passwordlessSyncUsers = users;

              cursorTheme = {
                package = pkgs.catppuccin-cursors.mochaMauve;
                name = "catppuccin-mocha-mauve-cursors";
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
      }
      # fonts
      {
        fonts.packages = with pkgs; [
          maple-mono.NF
          inter
          noto-fonts
          noto-fonts-cjk-sans
          noto-fonts-color-emoji
        ];

        fonts.fontconfig = {
          enable = true;
          antialias = true;
          hinting.enable = true;
          subpixel.rgba = "rgb";
          defaultFonts = {
            monospace = [ "Maple Mono NF" ];
            sansSerif = [ "Inter" ];
            serif = [ "Noto Serif" ];
            emoji = [ "Noto Color Emoji" ];
          };
        };
      }
      # catppuccin
      {
        catppuccin.cache.enable = true;

        catppuccin = {
          enable = true;
          autoEnable = false;
          grub = {
            enable = true;
            flavor = "mocha";
          };
          plymouth = {
            enable = true;
            flavor = "mocha";
          };
        };
      }
    ]
  );
}
