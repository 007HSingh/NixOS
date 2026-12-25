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
                inherit (config.stylix.cursor) package name;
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
        };
      }
      # stylix
      {
        catppuccin.cache.enable = true;

        stylix.targets = {
          grub.enable = false;
          plymouth.enable = false;
        };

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

        stylix = {
          enable = true;
          autoEnable = true;

          base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";

          polarity = "dark";

          icons = {
            enable = true;
            package = pkgs.catppuccin-papirus-folders;
            dark = "Papirus-Dark";
            light = "Papirus-Light";
          };

          cursor = {
            package = pkgs.catppuccin-cursors.mochaMauve;
            name = "catppuccin-mocha-mauve-cursors";
            size = 24;
          };

          fonts = {
            monospace = {
              package = pkgs.maple-mono.NF;
              name = "Maple Mono NF";
            };

            sansSerif = {
              package = pkgs.inter;
              name = "Inter";
            };

            serif = {
              package = pkgs.noto-fonts;
              name = "Noto Serif";
            };

            emoji = {
              package = pkgs.noto-fonts-color-emoji;
              name = "Noto Color Emoji";
            };

            sizes = {
              terminal = 12;
              applications = 11;
              desktop = 11;
              popups = 11;
            };
          };

          opacity = {
            applications = 0.95;
            terminal = 0.85;
            desktop = 1.0;
            popups = 0.92;
          };
        };
      }
    ]
  );
}
