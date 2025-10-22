# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example using a common provider like AWS
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine (EC2 instance in AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"               # Free tier eligible instance type
  
  tags = {
    Name = "example-vm"
  }
  
  # Optional: specify additional configuration
  key_name = "my-key-pair"  # Replace with your key pair name
  
  # Optional: configure root block device
  root_block_device {
    volume_type           = "gp2"
    volume_size           = 20
    delete_on_termination = true
  }
  
  # Optional: configure network
  vpc_security_group_ids = ["sg-12345"]  # Replace with your security group ID
  subnet_id              = "subnet-12345" # Replace with your subnet ID
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.example_vm.id
}

# Output the public IP
output "public_ip" {
  value = aws_instance.example_vm.public_ip
}