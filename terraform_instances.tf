variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 3
}

variable "instance_names" {
  description = "List of instance names"
  type        = list(string)
  default     = ["web-server-1", "web-server-2", "web-server-3"]
}

variable "instance_types" {
  description = "List of instance types"
  type        = list(string)
  default     = ["t2.micro", "t2.small", "t2.medium"]
}

# Example resource using the list variables
resource "null_resource" "instances" {
  count = var.instance_count

  triggers = {
    name = var.instance_names[count.index]
    type = var.instance_types[count.index]
  }
}
