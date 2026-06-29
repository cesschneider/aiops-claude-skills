# Módulo Terraform Template para Database (PostgreSQL/MySQL)
# Este módulo é usado pelas Claude Skills para provisionar recursos de forma padronizada.

variable "environment" {
  description = "Ambiente de deploy (dev, stg, prod)"
  type        = string
  default     = "dev"
}

variable "db_engine" {
  description = "Engine do banco de dados (postgres, mysql)"
  type        = string
  default     = "postgres"
}

variable "instance_class" {
  description = "Tamanho da instância"
  type        = string
  default     = "db.t3.micro"
}

# Mock de um recurso AWS RDS
resource "aws_db_instance" "default" {
  identifier           = "aiops-db-${var.environment}"
  allocated_storage    = 20
  storage_type         = "gp2"
  engine               = var.db_engine
  engine_version       = var.db_engine == "postgres" ? "14.7" : "8.0"
  instance_class       = var.instance_class
  username             = "admin"
  password             = "supersecret" # Em prod, use Secrets Manager
  parameter_group_name = "default.${var.db_engine}14"
  skip_final_snapshot  = true
  
  tags = {
    Environment = var.environment
    ManagedBy   = "Claude-AIOps-Agent"
  }
}

output "db_endpoint" {
  value = aws_db_instance.default.endpoint
}
