module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.11"

  cluster_name    = var.cluster_name
  cluster_version = var.kubernetes_version

  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  enable_irsa = true

  eks_managed_node_groups = {
    default = {
      ami_type       = "AL2_x86_64"
      instance_types = var.node_instance_types

      min_size     = 1
      max_size     = 5
      desired_size = var.desired_size

      capacity_type = "ON_DEMAND"
      labels = {
        "workload" = "general"
      }
      tags = {
        "Name" = "${var.cluster_name}-mng"
      }
    }
  }

  tags = {
    Project = var.cluster_name
  }
}
