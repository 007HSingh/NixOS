{
  lib,
  config,
  inputs,
  flakePath,
  ...
}:

let
  cfg = config.modules.home.desktop;
  dotfiles = "${flakePath}/dotfiles";
  # Keep the checked-in config editable without rebuilding Home Manager.
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "neovim";
    umbriel = "umbriel";
    luciole = "luciole";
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
        stylix.targets.noctalia.enable = false;

        programs.noctalia.enable = true;

        xdg.configFile."noctalia/config.toml".source = create_symlink "${dotfiles}/noctalia/config.toml";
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
