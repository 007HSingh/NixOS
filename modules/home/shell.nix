{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.modules.home.shell;
in
{
  options.modules.home.shell.enable = lib.mkEnableOption "shell, command-line tools and git";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # shell
      {
        programs = {
          zsh = {
            enable = true;
            dotDir = "${config.xdg.configHome}/zsh";

            enableCompletion = true;
            history = {
              size = 10000;
              path = "${config.xdg.dataHome}/zsh/history";
              save = 10000;
              share = true;
              ignoreDups = true;
              ignoreSpace = true;
            };

            initContent = ''
              zstyle ':completion:*' menu select
              zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

              setopt TRANSIENT_RPROMPT
            '';

            shellAliases = {
              update = "nh os switch";
              clean = "nh clean all --keep 1 --no-gcroots";
              zathura = "zathura --fork";

              nom-build = "nom build";
              nom-shell = "nom shell";
              nom-develop = "nom develop";
              nom-run = "nom run";

              cat = "bat";

              gs = "git status";
              ga = "git add";
              gc = "git commit";
              gp = "git push";
              gl = "git pull";
              gd = "git diff";

              ".." = "cd ..";
              "..." = "cd ../..";
              "...." = "cd ../../..";
            };

            autosuggestion = {
              enable = true;
              strategy = [
                "history"
                "completion"
              ];
            };

            syntaxHighlighting = {
              enable = true;
            };

            plugins = [
              {
                name = "zsh-you-should-use";
                src = pkgs.zsh-you-should-use;
              }
              {
                name = "fzf-tab";
                src = pkgs.zsh-fzf-tab;
              }
            ];
          };

          starship = {
            enable = true;
            enableZshIntegration = true;
            settings = {
              format = "$directory$git_branch$git_status$nix_shell$python$rust$java$kotlin$golang$battery$cmd_duration$line_break$character";
              right_format = "$time";
              scan_timeout = 100;
              command_timeout = 500;
              add_newline = false;

              character = {
                success_symbol = "[❯](bold green)";
                error_symbol = "[❯](bold red)";
                vicmd_symbol = "[V](bold yellow)";
              };

              directory = {
                style = "bold lavender";
                truncation_length = 3;
                truncation_symbol = ".../";
                fish_style_pwd_dir_length = 1;
                truncate_to_repo = true;
                read_only = " 󰌾";
                format = " [$path]($style)[$read_only]($read_only_style) ";
              };

              git_branch = {
                symbol = " ";
                style = "bold mauve";
                format = "[$symbol$branch]($style) ";
              };

              git_status = {
                style = "bold red";
                format = "([$all_status$ahead_behind]($style) )";
                ignore_submodules = true;
                conflicted = "󰞇 ";
                ahead = "󰶣";
                behind = "󰶡";
                diverged = "󰶤";
                untracked = "󰋗 ";
                stashed = "󰏗 ";
                modified = "󰏫 ";
                staged = "󰐖 ";
                renamed = "󰑕 ";
                deleted = "󰆴 ";
              };

              nix_shell = {
                symbol = "󱄅 ";
                style = "bold sky";
                format = "[$symbol$state]($style) ";
              };

              cmd_duration = {
                min_time = 2000;
                style = "bold yellow";
                format = "󱎫 [$duration]($style) ";
              };

              python = {
                symbol = " ";
                style = "bold yellow";
                format = "[$symbol$version]($style) ";
                detect_files = [
                  "requirements.txt"
                  ".python-version"
                  "pyproject.toml"
                  "setup.py"
                  "setup.cfg"
                  "Pipfile"
                  "tox.ini"
                  ".venv"
                ];
                detect_extensions = [ "py" ];
                detect_folders = [
                  ".venv"
                  "venv"
                  "__pycache__"
                ];
              };

              rust = {
                symbol = " ";
                style = "bold peach";
                format = "[$symbol$version]($style) ";
              };

              java = {
                symbol = " ";
                style = "bold red";
                format = "[$symbol$version]($style) ";
              };

              kotlin = {
                symbol = " ";
                style = "bold mauve";
                format = "[$symbol$version]($style) ";
              };

              golang = {
                symbol = " ";
                style = "bold sky";
                format = "[$symbol$version]($style) ";
              };

              battery = {
                display = [
                  {
                    threshold = 30;
                    style = "bold red";
                    charging_symbol = "󰂄 ";
                    discharging_symbol = "󰂃 ";
                  }
                ];
              };

              time = {
                disabled = false;
                format = "[$time]($style)";
                style = "dimmed text";
                time_format = "%H:%M";
              };
            };
          };

          zoxide = {
            enable = true;
            enableZshIntegration = true;
          };

          fzf = {
            enable = true;
            enableZshIntegration = true;
            historyWidget.command = "";
          };

          direnv = {
            enable = true;
            silent = true;
            nix-direnv.enable = true;
            enableZshIntegration = true;
          };

          eza = {
            enable = true;
            enableZshIntegration = true;
            git = true;
            icons = "always";
          };

          bat = {
            enable = true;
          };

          ripgrep.enable = true;

          fd = {
            enable = true;
            hidden = true;
          };

          lazygit = {
            enable = true;
            enableZshIntegration = true;
          };

          cava = {
            enable = true;
            settings = {
              general = {
                framerate = 60;
                bar_width = 2;
                bar_spacing = 1;
              };
              smoothing.monstercat = 1;
            };
          };

          pay-respects = {
            enable = true;
            enableZshIntegration = true;
            options = [
              "--alias"
              "--nocnf"
            ];
          };

          atuin = {
            enable = true;
            enableZshIntegration = true;
            settings = {
              auto_sync = false;
              update_check = false;

              # Search behaviour
              search_mode = "fuzzy";
              search_mode_shell_up_key_binding = "prefix";

              # Filtering
              filter_mode = "workspace";
              filter_mode_shell_up_key_binding = "directory";

              # UI
              style = "compact";
              inline_height = 20;
              invert = false;
              show_preview = true;
              max_preview_height = 4;
              show_help = false;

              # Behaviour
              enter_accept = true;
              store_failed = false;

              # Noise filtering
              history_filter = [
                "^ls$"
                "^ls "
                "^cd$"
                "^cd "
                "^pwd$"
                "^exit$"
                "^clear$"
                "^history$"
              ];
              cwd_filter = [
                "/.ssh"
                "^/tmp"
              ];

              # Columns
              ui = {
                columns = [
                  "exit"
                  "duration"
                  {
                    type = "directory";
                    width = 25;
                  }
                  "command"
                ];
                syntax_highlight = true;
              };
            };
          };

          nix-your-shell = {
            enable = true;
            enableZshIntegration = true;
          };

          gh = {
            enable = true;
            gitCredentialHelper.enable = true;
            settings = {
              git_protocol = "https";
              prompt = "enabled";
            };
          };

          tealdeer = {
            enable = true;
            settings = {
              updates = {
                auto_update = true;
                auto_update_interval_hours = 720;
              };
              display = {
                compact = false;
                use_pager = false;
              };
            };
          };

          kitty = {
            enable = true;
            font = {
              name = "Maple Mono NF";
              size = 12;
            };
            settings = {
              modify_font = "cell_height 125%";
              enable_ligatures = "always";
              background_blur = 20;
              window_padding_width = 16;
              window_margin_width = 2;
              hide_window_decorations = "yes";
              inactive_text_alpha = "0.8";
              placement_strategy = "center";
              cursor_shape = "beam";
              cursor_blink_interval = "0.5";
              cursor_stop_blinking_after = 0;
              cursor_trail = 3;
              cursor_trail_decay = "0.15 0.5";
              url_style = "single";
              tab_bar_style = "powerline";
              tab_powerline_style = "slanted";
              tab_title_template = "{index}: {title}";
              shell_integration = "enabled";
              scrollback_lines = 10000;
              enable_audio_bell = "no";
              repaint_delay = 10;
              input_delay = 3;
              confirm_os_window_close = 0;
              allow_hyperlinks = "yes";
              detect_urls = "yes";
              copy_on_select = "no";
              clipboard_control = "write-clipboard write-primary";
              shell = "/run/current-system/sw/bin/zsh";
              working_directory = "home";
              vsync = "yes";
            };
            keybindings = {
              "ctrl+shift+t" = "new_tab";
              "ctrl+shift+w" = "close_tab";
              "ctrl+tab" = "next_tab";
              "ctrl+shift+tab" = "previous_tab";
              "ctrl+shift+d" = "launch --location=hsplit";
              "ctrl+shift+D" = "launch --location=vsplit";
              "ctrl+shift+h" = "neighboring_window left";
              "ctrl+shift+l" = "neighboring_window right";
              "ctrl+shift+k" = "neighboring_window up";
              "ctrl+shift+j" = "neighboring_window down";
              "ctrl+equal" = "increase_font_size";
              "ctrl+minus" = "decrease_font_size";
              "ctrl+0" = "reset_font_size";
              "ctrl+shift+c" = "copy_to_clipboard";
              "ctrl+shift+v" = "paste_from_clipboard";
              "ctrl+shift+f" = "search";
            };
          };
        };

        catppuccin = {
          autoEnable = false;
          enable = true;
          flavor = "mocha";

          starship.enable = true;
          cava.enable = true;
          kitty.enable = true;
          bat.enable = true;
          lazygit.enable = true;
          fzf.enable = true;
        };
      }
      # utilities
      {
        catppuccin = {
          eza = {
            enable = true;
            flavor = "mocha";
          };
          btop = {
            enable = true;
            flavor = "mocha";
          };
          yazi = {
            enable = true;
            flavor = "mocha";
          };
        };

        programs = {
          yazi = {
            enable = true;
            enableZshIntegration = true;
            shellWrapperName = "y";
          };
          btop = {
            enable = true;
            settings = {
              theme_background = true;
              truecolor = true;
              force_tty = false;
              presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
              vim_keys = false;
              rounded_corners = true;
              terminal_sync = true;
              graph_symbol = "braille";
              graph_symbol_cpu = "default";
              graph_symbol_gpu = "default";
              graph_symbol_mem = "default";
              graph_symbol_net = "default";
              graph_symbol_proc = "default";
              shown_boxes = "cpu mem net proc";
              update_ms = 2000;
              proc_sorting = "cpu lazy";
              proc_reversed = false;
              proc_tree = false;
              proc_colors = true;
              proc_gradient = true;
              proc_per_core = false;
              proc_mem_bytes = true;
              proc_cpu_graphs = true;
              proc_info_smaps = false;
              proc_left = false;
              proc_filter_kernel = false;
              proc_aggregate = false;
              keep_dead_proc_usage = false;
              cpu_graph_upper = "Auto";
              cpu_graph_lower = "Auto";
              show_gpu_info = "Auto";
              cpu_invert_lower = true;
              cpu_single_graph = false;
              cpu_bottom = false;
              show_uptime = true;
              show_cpu_watts = true;
              check_temp = true;
              cpu_sensor = "Auto";
              show_coretemp = true;
              cpu_core_map = "";
              temp_scale = "celsius";
              base_10_sizes = false;
              show_cpu_freq = true;
              freq_mode = "first";
              clock_format = "%X";
              background_update = true;
              custom_cpu_name = "";
              disks_filter = "";
              mem_graphs = true;
              mem_below_net = false;
              zfs_arc_cached = true;
              show_swap = true;
              swap_disk = true;
              show_disks = true;
              only_physical = true;
              use_fstab = true;
              zfs_hide_datasets = false;
              disk_free_priv = false;
              show_io_stat = true;
              io_mode = false;
              io_graph_combined = false;
              io_graph_speeds = "";
              net_download = 100;
              net_upload = 100;
              net_auto = true;
              net_sync = true;
              net_iface = "";
              base_10_bitrate = "Auto";
              show_battery = true;
              selected_battery = "Auto";
              show_battery_watts = true;
              log_level = "WARNING";
              save_config_on_exit = true;
              nvml_measure_pcie_speeds = true;
              rsmi_measure_pcie_speeds = true;
              gpu_mirror_graph = true;
              shown_gpus = "nvidia amd intel";
            };
          };
          fastfetch = {
            enable = true;
            settings = {
              "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
              logo = {
                type = "builtin";
                source = "NixOS_small";
                padding = {
                  top = 1;
                  left = 2;
                  right = 2;
                };
              };
              display = {
                separator = " ❯ ";
                color.keys = "magenta";
              };
              modules = [
                "break"
                {
                  type = "title";
                  key = "";
                  format = "{user-name}@{host-name}";
                }
                {
                  type = "separator";
                  string = "──────────────────────";
                }
                {
                  type = "os";
                  key = "󱄅";
                  format = "{3} {12}";
                }
                {
                  type = "kernel";
                  key = "";
                }
                {
                  type = "shell";
                  key = "";
                }
                {
                  type = "wm";
                  key = "";
                }
                {
                  type = "terminal";
                  key = "";
                }
                {
                  type = "font";
                  key = "󰛖";
                }
                {
                  type = "separator";
                  string = "──────────────────────";
                }
                {
                  type = "cpu";
                  key = "";
                }
                {
                  type = "gpu";
                  key = "󰍺";
                }
                {
                  type = "memory";
                  key = "󰍛";
                }
                {
                  type = "disk";
                  key = "󰋊";
                  folders = "/";
                }
                {
                  type = "display";
                  key = "󰍹";
                }
                {
                  type = "battery";
                  key = "󰁹";
                }
                {
                  type = "separator";
                  string = "──────────────────────";
                }
                {
                  type = "uptime";
                  key = "󱎫";
                }
                {
                  type = "packages";
                  key = "󰏖";
                }
                "break"
                {
                  type = "colors";
                  symbol = "circle";
                }
              ];
            };
          };
        };
      }
      # git
      {
        programs.git = {
          enable = true;
          settings = {
            user.name = "Harsh Singh";
            user.email = "singhharsh25032008@gmail.com";
            init.defaultBranch = "main";

            diff.colorMoved = "default";

            alias = {
              st = "status";
              co = "checkout";
              br = "branch";
              ci = "commit";
              lg = "log --oneline --graph --decorate";
            };
          };
        };

        programs.delta = {
          enable = true;
          enableGitIntegration = true;
          options = {
            side-by-side = true;
            line-numbers = true;
            navigate = true;
            hyperlinks = true;
          };
        };

        catppuccin.delta = {
          enable = true;
          flavor = "mocha";
        };
      }
    ]
  );
}
