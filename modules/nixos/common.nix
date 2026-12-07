{ pkgs, lib, ... }:

{
  # --- Nix ---------------------------------------------------------------
  nix = {
    package = pkgs.nixVersions.nix_2_36;

    settings = {
      experimental-features = [
        "ca-derivations"
        "dynamic-derivations"
        "flakes"
        "nix-command"
        "recursive-nix"
      ];
      auto-optimise-store = true;
      trusted-users = [
        "root"
        "@wheel"
      ];
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 40d";
    };
    optimise.automatic = true;
  };

  # --- Boot --------------------------------------------------------------
  boot.loader.efi.canTouchEfiVariables = true;

  # --- Locale ------------------------------------------------------------
  time.timeZone = "Europe/London";

  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  console.keyMap = "uk";

  services = {
    xserver.xkb = {
      layout = "us";
      variant = "";
    };

    openssh.enable = true;

    tuned.enable = true;
  };

  # --- Users -------------------------------------------------------------
  users.users.pixel = {
    isNormalUser = true;
    description = "pixel";
    shell = pkgs.fish;
    extraGroups = [ "wheel" ];
  };

  programs.fish.enable = true;

  # Extend sudo timeout for better UX
  security.sudo.extraConfig = ''
    Defaults timestamp_timeout=15
    Defaults timestamp_type=global
  '';

  environment.systemPackages = with pkgs; [
    wget
    curl
    sops
    age
  ];

  system.activationScripts.activation-diff = {
    supportsDryActivation = true;
    text = ''
      if [[ -e /run/current-system ]]; then
        ${lib.getExe pkgs.dix} diff /run/current-system "$systemConfig"
      fi
    '';
  };

  # This option defines the first version of NixOS you have installed on this
  # particular machine, and is used to maintain compatibility with application
  # data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any
  # reason, even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are
  # pulled from, so changing it will NOT upgrade your system - see
  # https://nixos.org/manual/nixos/stable/#sec-upgrading for how to actually do
  # that.
  #
  # This value being lower than the current NixOS release does NOT mean your
  # system is out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes
  # it would make to your configuration, and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or
  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = lib.mkDefault "25.05";
}
