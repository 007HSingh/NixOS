# Which modules each host and user turns on.
{
  predator = {
    modules.system = {
      core.enable = true;
      desktop.enable = true;
      hardware.enable = true;
      network.enable = true;
      services.enable = true;
    };
  };

  harsh = {
    modules.home = {
      desktop.enable = true;
      apps.enable = true;
      shell.enable = true;
      neovim.enable = true;
    };
  };
}
