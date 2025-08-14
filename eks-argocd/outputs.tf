output "cluster_name" {
  value = module.eks.cluster_name
}

output "eks_update_kubeconfig" {
  value = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}"
}

output "argocd_namespace" {
  value = "argocd"
}
