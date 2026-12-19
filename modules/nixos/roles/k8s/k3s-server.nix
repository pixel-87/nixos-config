{ pkgs, ... }:

{
  imports = [
    ../../services/k3s/flux.nix
  ];

  services.k3s = {
    enable = true;
    role = "server";
    extraFlags = [
      "--write-kubeconfig-mode=0644"
    ];
  };

  environment = {
    systemPackages = with pkgs; [
      kubectl
      kubernetes-helm
      fluxcd
      k9s
    ];

    variables.KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
  };

  networking.firewall = {
    trustedInterfaces = [
      "cni0"
      "flannel.1"
    ];
    checkReversePath = "loose";
    allowedTCPPorts = [ 6443 ];
    allowedUDPPorts = [ 8472 ];
  };
}
