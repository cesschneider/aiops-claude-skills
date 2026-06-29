# Módulo Terraform Template para Kubernetes (EKS)
# Este módulo é usado pelas Claude Skills para provisionar clusters EKS.

variable "cluster_name" {
  description = "Nome do cluster Kubernetes"
  type        = string
  default     = "aiops-cluster"
}

variable "environment" {
  description = "Ambiente de deploy (dev, stg, prod)"
  type        = string
  default     = "dev"
}

variable "node_count" {
  description = "Número de nós no node group"
  type        = number
  default     = 2
}

# Mock de um recurso AWS EKS Cluster
resource "aws_eks_cluster" "main" {
  name     = "${var.cluster_name}-${var.environment}"
  role_arn = "arn:aws:iam::123456789012:role/eks-cluster-role"

  vpc_config {
    subnet_ids = ["subnet-12345", "subnet-67890"]
  }

  tags = {
    Environment = var.environment
    ManagedBy   = "Claude-AIOps-Agent"
  }
}

# Mock de um Node Group
resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "standard-nodes"
  node_role_arn   = "arn:aws:iam::123456789012:role/eks-node-role"
  subnet_ids      = ["subnet-12345", "subnet-67890"]

  scaling_config {
    desired_size = var.node_count
    max_size     = var.node_count + 2
    min_size     = 1
  }

  instance_types = ["t3.medium"]
}

output "cluster_endpoint" {
  value = aws_eks_cluster.main.endpoint
}
