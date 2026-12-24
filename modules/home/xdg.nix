{
  lib,
  config,
  flakePath,
  inputs,
  ...
}:

let
  cfg = config.modules.home.xdg;
  dotfiles = "${flakePath}/dotfiles";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "neovim";
    umbriel = "umbriel";
    luciole = "luciole";
  };
in
{
  options.modules.home.xdg.enable = lib.mkEnableOption "XDG user dirs and config/ symlinks";

  config = lib.mkIf cfg.enable {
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
  };
}
