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
    luciole = "luciole";
    noctalia = "noctalia";
  };
in
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  options.modules.home.desktop.enable = lib.mkEnableOption "desktop shell and XDG config";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # noctalia
      {
        programs.noctalia.enable = true;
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
