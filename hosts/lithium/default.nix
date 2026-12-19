{
  lib,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../../modules/nixos/roles/k8s/k3s-server.nix
    ../../modules/nixos/tailscale.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot = {
    loader.systemd-boot = {
      enable = true;
      graceful = true;
    };

    kernelParams = [ "systemd.swap=0" ];
  };

  programs.dconf.enable = true;

  networking = {
    hostName = "lithium";
    defaultGateway = "192.168.0.1";

    firewall = {
      enable = true;
      allowedTCPPorts = [
        22
        80
        443
        30565
      ];
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.pixel.group = "lithium";

  users.groups.lithium = { };

  swapDevices = lib.mkForce [ ];
  zramSwap.enable = lib.mkForce false;

  # Enable the OpenSSH daemon.
  services.openssh = {
    settings = {
      PermitRootLogin = "no";
    };
  };
}
