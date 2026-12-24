{
  inputs,
  ...
}:

{
  imports = [
    ./hardware.nix
    inputs.self.nixosModules.profile-predator
  ];

  networking.hostName = "predator";

  # PCI addresses identify the integrated Intel and discrete NVIDIA GPUs for PRIME.
  hardware.nvidia.prime = {
    sync.enable = true;

    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };

  # This is the install-era compatibility baseline, not the current release.
  system.stateVersion = "25.11";
}
