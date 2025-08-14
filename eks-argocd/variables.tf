variable "region" {
  type        = string
  default     = "ap-southeast-1"
  description = "AWS region"
}

variable "cluster_name" {
  type        = string
  default     = "demo-eks-argocd"
}

variable "kubernetes_version" {
  type        = string
  default     = "1.30"
}

variable "node_instance_types" {
  type        = list(string)
  default     = ["t3.large"]
}

variable "desired_size" {
  type    = number
  default = 2
}
