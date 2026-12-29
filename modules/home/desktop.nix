{
  lib,
  config,
  inputs,
  pkgs,
  flakePath,
  ...
}:

let
  cfg = config.modules.home.desktop;
  dotfiles = "${flakePath}/dotfiles";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "neovim";
    umbriel = "umbriel";
  };
in
{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default
  ];

  options.modules.home.desktop.enable = lib.mkEnableOption "desktop shell and XDG config";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # noctalia
      {
        programs.noctalia = {
          enable = true;

          settings = {
            shell = {
              font_family = "Inter SemiBold";
              corner_radius_scale = 1.4;
              greeter_sync.auto_sync = true;
              panel.transparency_mode = "glass";
              screenshot.directory = "~/Pictures/Screenshots";
              avatar_path = "${config.home.homeDirectory}/Downloads/pfp.jpg";
              launcher = {
                app_grid = true;
                sort_by_usage = false;
              };
            };
            theme = {
              mode = "dark";
              source = "builtin";
              builtin = "Catppuccin";
              templates = {
                enable_builtin_templates = true;
                builtin_ids = [
                  "luciole"
                  "umbriel"
                ];
              };
            };
            bar = {
              order = [ "main" ];
              main = {
                position = "top";
                thickness = 25;
                background_opacity = 0.6;
                margin_edge = 1;
                margin_ends = 75;
                padding = 12;
                widget_spacing = 10;
                scale = 0.8;
                shadow = true;
                reserve_space = true;
                start = [
                  "control-center"
                  "wallpaper"
                  "clipboard"
                  "group:g2"
                ];
                center = [
                  "workspaces"
                  "clock"
                  "audio_visualizer"
                ];
                end = [
                  "weather"
                  "group:g1"
                  "date"
                  "battery"
                ];
                capsule_opacity = 0.5;
                capsule_group = [
                  {
                    accordion = true;
                    accordion_direction = "end";
                    border_width = 1.0;
                    enabled = true;
                    fill = "surface";
                    id = "g1";
                    members = [
                      "temp"
                      "cpu"
                      "ram"
                    ];
                    opacity = 0.8;
                    padding = 6.0;
                  }
                  {
                    accordion = false;
                    accordion_direction = "end";
                    border_width = 1.0;
                    enabled = true;
                    fill = "surface";
                    id = "g2";
                    members = [
                      "network"
                      "bluetooth"
                    ];
                    opacity = 0.8;
                    padding = 6.0;
                  }
                ];
              };
            };
            wallpaper = {
              enabled = true;
              fill_mode = "crop";
              directory = "~/.config/wallpapers";
              transition = [
                "fade"
                "wipe"
                "disc"
                "stripes"
                "zoom"
                "honeycomb"
              ];
              transition_duration = 1500;
              transition_on_startup = true;
              default.path = "~/.config/wallpapers/wallpaper-27.jpg";
              automation.enabled = false;
            };
            backdrop.enabled = true;
            nightlight = {
              enabled = true;
              temperature_day = 6500;
              temperature_night = 3000;
            };
            location = {
              address = "Kolkata, India";
              auto_locate = true;
            };
            dock.enabled = false;
            osd.background_opacity = 0.9;
            lockscreen = {
              blur_intensity = 0.7;
              tint_color = "surface";
            };
            notification = {
              layer = "overlay";
              background_opacity = 0.85;
              offset_x = 15;
              offset_y = 8;
            };
            weather = {
              enabled = true;
              unit = "celsius";
            };
            brightness.enable_ddcutil = true;
            widget = {
              battery = {
                show_label = false;
                display_mode = "graphic";
              };
              brightness.show_label = false;
              volume.show_label = false;
              network.show_label = false;
              media = {
                max_length = 200;
                scale = 0.9;
                album_art_only = true;
                hide_when_no_media = true;
                rotate_album_art = true;
              };
              workspaces = {
                show_labels = false;
                show_icons = false;
                style = "focus_hint";
              };
              weather.show_condition = false;
              audio_visualizer = {
                centered = false;
                font_scale = 1.01;
                show_wave = true;
                show_when_idle = true;
                width = 100;
              };
              clock.anchor = true;
              date.anchor = true;
            };
            battery.warning_threshold = 20;
            lockscreen_widgets = {
              enabled = false;
              schema_version = 2;
              widget_order = [
                "lockscreen-login-box@HDMI-A-1"
                "lockscreen-login-box@eDP-1"
              ];
              grid = {
                cell_size = 16;
                major_interval = 4;
                visible = true;
              };
              widget = {
                "lockscreen-login-box@HDMI-A-1" = {
                  box_height = 196.0;
                  box_width = 810.0;
                  cx = 512.0;
                  cy = 586.0;
                  output = "HDMI-A-1";
                  placement_height = 768.0;
                  placement_width = 1024.0;
                  rotation = 0.0;
                  type = "login_box";
                  settings = {
                    background_color = "surface_container";
                    background_opacity = 0.88;
                    background_radius = 12.0;
                    center_password_text = false;
                    input_opacity = 1.0;
                    input_radius = 6.0;
                    layout = "regular";
                    show_caps_lock = true;
                    show_keyboard_layout = true;
                    show_login_button = true;
                    show_media = true;
                    show_session_buttons = true;
                    show_unlock_hint = true;
                    show_weather = true;
                  };
                };
                "lockscreen-login-box@eDP-1" = {
                  box_height = 196.0;
                  box_width = 810.0;
                  cx = 960.0;
                  cy = 1077.0;
                  output = "eDP-1";
                  placement_height = 1200.0;
                  placement_width = 1920.0;
                  rotation = 0.0;
                  type = "login_box";
                  settings = {
                    center_password_text = false;
                    layout = "regular";
                    show_caps_lock = true;
                    show_keyboard_layout = true;
                    show_login_button = true;
                    show_media = true;
                    show_session_buttons = true;
                    show_unlock_hint = true;
                    show_weather = true;
                  };
                };
              };
            };
          };
        };
      }
      # luciole
      {
        programs.luciole = {
          enable = true;

          settings.browser = {
            view_mode = "miller";
            density = "comfortable";
            corner_radius_scale = 1.5;
            background_opacity = 0.92;
            show_close_buttons = false;
          };
        };
      }
      # cursor
      {
        home.pointerCursor = {
          enable = true;
          package = pkgs.catppuccin-cursors.mochaMauve;
          name = "catppuccin-mocha-mauve-cursors";
          size = 24;
          gtk.enable = true;
        };
      }
      # icons
      {
        gtk.enable = true;

        catppuccin.gtk.icon = {
          enable = true;
          flavor = "mocha";
          accent = "mauve";
        };
      }
      # xdg
      {
        xdg = {
          enable = true;
          userDirs = {
            enable = true;
            createDirectories = true;
            setSessionVariables = true;
          };

          mimeApps = {
            enable = true;
            defaultApplications."inode/directory" = "dev.noctalia.luciole.desktop";
          };
        };

        xdg.configFile =
          builtins.mapAttrs (_name: subpath: {
            source = create_symlink "${dotfiles}/${subpath}";
            recursive = true;
          }) configs
          // {
            wallpapers.source = inputs.wallpapers;
          };
      }
    ]
  );
}
