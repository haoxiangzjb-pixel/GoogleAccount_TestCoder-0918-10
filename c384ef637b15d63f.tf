
# Variáveis para entrada de usuário em Terraform

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-instancia"
}

variable "instance_type" {
  description = "Tipo da instância"
  type        = string
  default     = "t2.micro"
}

variable "region" {
  description = "Região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  default     = ""
}

variable "ami_id" {
  description = "ID da imagem AMI"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"
}

variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser dev, staging ou prod."
  }
}

# Exemplo de uso das variáveis
output "instance_info" {
  value = "Instância ${var.instance_name} do tipo ${var.instance_type} será criada na região ${var.region}"
}

