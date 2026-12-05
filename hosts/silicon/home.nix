{
  # Override `username` on `hosts.silicon` in modules/flake/hosts.nix before
  # the first `darwin-rebuild switch` if the macOS account isn't "pixel".
  myModules.alacritty.enable = true;
}
