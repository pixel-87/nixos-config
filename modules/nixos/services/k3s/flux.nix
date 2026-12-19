_:

{
  services.k3s.manifests = {
    flux-operator = {
      target = "00-flux-operator.yaml";
      content = {
        apiVersion = "helm.cattle.io/v1";
        kind = "HelmChart";
        metadata = {
          name = "flux-operator";
          namespace = "kube-system";
        };
        spec = {
          chart = "oci://ghcr.io/controlplaneio-fluxcd/charts/flux-operator";
          version = "0.65.0";
          targetNamespace = "flux-system";
          createNamespace = true;
        };
      };
    };

    flux-instance = {
      target = "01-flux-instance.yaml";
      source = ../../../../k8s/flux-system/flux.yaml;
    };
  };
}
