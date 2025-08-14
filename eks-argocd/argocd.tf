resource "helm_release" "argocd" {
  name             = "argo-cd"
  namespace        = "argocd"
  create_namespace = true

  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "7.7.11" # pin a version so upgrades are explicit

  # Base sane defaults. Keep server as ClusterIP and expose via Ingress.
  values = [<<-YAML
    global:
      image:
        tag: v2.11.3

    configs:
      params:
        # keep RBAC manageable; don't auto-admin every user
        server.insecure: true  # TLS handled by ingress (terminate at LB/ingress)
    server:
      service:
        type: ClusterIP
      ingress:
        enabled: true
        ingressClassName: nginx
        hosts:
          - argocd.${var.cluster_name}.internal
        paths:
          - /
        annotations:
          kubernetes.io/ingress.class: nginx
          nginx.ingress.kubernetes.io/backend-protocol: "HTTP"
        tls: []  # provide certs if you use a public DNS (ACM via controller)
  YAML
  ]

  timeout = 600
  depends_on = [module.eks]
}
