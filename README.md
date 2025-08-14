# gic_argocd
Clusters monitoring tools.

## Prerequisites
- Terraform
- AWS CLI
- kubectl
- Helm
- ArgoCD

## Usage
```bash
terraform init
terraform plan
terraform apply
# then:
aws eks update-kubeconfig --name demo-eks-argocd --region ap-southeast-1

# Optional: port-forward if you didn’t expose Ingress/LB yet
kubectl -n argocd port-forward svc/argo-cd-argocd-server 8080:80
# login:
kubectl -n argocd get secret argo-cd-argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
open http://localhost:8080
```

