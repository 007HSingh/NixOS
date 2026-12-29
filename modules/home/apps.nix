{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:

let
  cfg = config.modules.home.apps;
in
{
  options.modules.home.apps.enable = lib.mkEnableOption "user applications";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # browser
      {
        catppuccin.firefox = {
          enable = true;
          flavor = "mocha";
          accent = "mauve";
          force = true;
        };

        programs.firefox = {
          enable = true;
          package = pkgs.firefox;
          configPath = "${config.xdg.configHome}/mozilla/firefox";

          profiles.default = {
            id = 0;
            name = "default";
            isDefault = true;

            extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
              ublock-origin
              darkreader
              stylus
              keepassxc-browser
            ];

            search = {
              force = true;
              default = "ddg";
            };

            settings = {
              # Keep Home Manager-managed extensions enabled despite Firefox install-scope checks.
              "extensions.autoDisableScopes" = 0;
              "extensions.enabledScopes" = 5;

              "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
              "browser.newtabpage.activity-stream.feeds.topsites" = false;
              "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
              "browser.newtabpage.activity-stream.showSponsored" = false;

              "network.dns.disablePrefetch" = true;
              "network.http.speculative-parallel-limit" = 0;
              "network.prefetch-next" = false;
              "media.peerconnection.ice.default_address_only" = true;
              "privacy.clearOnShutdown_v2.formdata" = true;

              # Enable playback of DRM-protected media.
              "media.eme.enabled" = true;

              "toolkit.telemetry.reportingpolicy.firstRun" = false;
              "datareporting.policy.dataSubmissionPolicyAcceptedVersion" = 2;
              "datareporting.healthreport.uploadEnabled" = false;
              "app.shield.optoutstudies.enabled" = false;
              "browser.discovery.enabled" = false;

              "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

              "sidebar.verticalTabs" = true;
              "browser.tabs.drawInTitlebar" = true;
              "signon.rememberSignons" = false;
            };

            userChrome = ''
              /* Vertical tabs replace Firefox's horizontal tab strip. */
              #TabsToolbar {
                display: none !important;
              }

              scrollbar { width: 6px !important; height: 6px !important; }
              scrollbar thumb {
                background-color: #585b70 !important;
                border-radius: 4px !important;
              }
              scrollbar thumb:hover { background-color: #7f849c !important; }
              scrollbar track        { background-color: transparent !important; }
            '';
          };
        };
      }
      # passwords
      {
        programs.keepassxc = {
          enable = true;
          settings = {
            GUI.ApplicationTheme = "dark";
            Browser = {
              Enabled = true;
              UpdateBinaryPath = false;
            };
          };
        };
      }
      # media
      {
        programs.spicetify =
          let
            spicePkgs = inputs.spicetify.legacyPackages.${pkgs.stdenv.hostPlatform.system};
          in
          {
            enable = true;

            theme = spicePkgs.themes.catppuccin;
            colorScheme = "mocha";

            enabledExtensions = with spicePkgs.extensions; [
              adblock
              hidePodcasts
              shuffle
              playlistIcons
              spicyLyrics
              fullAppDisplay
              volumePercentage
              seekSong
              keyboardShortcut
              skipStats
            ];

            enabledCustomApps = with spicePkgs.apps; [
              newReleases
              ncsVisualizer
            ];

            enabledSnippets = with spicePkgs.snippets; [
              rotatingCoverart
              circularAlbumArt
              smoothProgressBar
              roundedImages
              modernScrollbar
              hoverPanels

              declutterNowPlayingBar
              removeTopSpacing
              removeUnusedSpace
              centeredLyrics
              hideSidebarScrollbar
              removeGradient

              pointer
            ];
          };
      }
      # zathura
      {
        catppuccin.zathura = {
          enable = true;
          flavor = "mocha";
        };

        programs.zathura = {
          enable = true;

          options = {
            recolor = true;
            recolor-keephue = true;

            render-loading = true;

            statusbar-h-padding = 10;
            statusbar-v-padding = 5;
            statusbar-basename = true;
            statusbar-page-percent = true;
            window-title-basename = true;
            window-title-page = true;

            pages-per-row = 1;
            first-page-column = "1:1";
            adjust-open = "best-fit";

            scroll-step = 60;
            scroll-page-aware = true;
            scroll-full-overlap = "0.1";
            zoom-step = 10;
            zoom-min = 10;
            zoom-max = 1000;

            font = "Maple Mono NF 11";
            guioptions = "";
            incremental-search = true;
            selection-clipboard = "clipboard";

            database = "sqlite";
          };

          mappings = {
            "j" = "scroll down";
            "k" = "scroll up";
            "h" = "scroll left";
            "l" = "scroll right";

            "J" = "navigate next";
            "K" = "navigate previous";
            "<C-d>" = "scroll half-down";
            "<C-u>" = "scroll half-up";
            "<C-f>" = "scroll full-down";
            "<C-b>" = "scroll full-up";
            "gg" = "goto top";
            "G" = "goto bottom";

            "+" = "zoom in";
            "-" = "zoom out";
            "a" = "adjust_window best-fit";
            "s" = "adjust_window width";

            "r" = "rotate rotate-cw";
            "R" = "rotate rotate-ccw";

            "<A-r>" = "recolor";

            "n" = "search forward";
            "N" = "search backward";

            "<Tab>" = "toggle_index";

            "f" = "follow";
            "<C-r>" = "reload";
            "q" = "quit";
          };
        };

        xdg.mimeApps = {
          enable = true;
          defaultApplications = {
            "application/pdf" = "org.pwmt.zathura.desktop";
            "application/epub+zip" = "org.pwmt.zathura.desktop";
            "image/vnd.djvu" = "org.pwmt.zathura.desktop";
            "image/vnd.djvu+multipage" = "org.pwmt.zathura.desktop";
            "application/x-cbz" = "org.pwmt.zathura.desktop";
            "application/x-cbr" = "org.pwmt.zathura.desktop";
          };
        };
      }
      # packages
      {
        programs = {
          nix-index-database.comma.enable = true;
          java = {
            enable = true;
            package = pkgs.jdk21;
          };
          devenv = {
            enable = true;
            enableZshIntegration = true;
          };
          obsidian = {
            enable = true;
            cli.enable = true;
            vaults.Notes.target = "Notes";
          };
        };

        home.packages = with pkgs; [
          poppler-utils

          (discord.override {
            withVencord = true;
          })

          unzip
          zip
          p7zip
          jq
          yq
          nix-output-monitor
          nix-tree
          typioca
          evtest
          ffmpeg

          wl-clipboard
          playerctl
        ];

        home = {
          sessionVariables = {
            BROWSER = "firefox";
            TERMINAL = "kitty";
            ELECTRON_OZONE_PLATFORM_HINT = "auto";
          };
        };
      }
    ]
  );
}
