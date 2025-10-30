# Definição de uma instância de servidor usando HCL (Terraform)
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # AMI do Ubuntu Server 20.04 LTS (N. Virginia)
  instance_type = "t3.micro"
  
  tags = {
    Name = "WebServer"
    Environment = "Development"
  }
  
  # Configurações adicionais de segurança e rede podem ser adicionadas aqui
  vpc_security_group_ids = ["sg-12345678"]  # Exemplo de ID de grupo de segurança
  subnet_id              = "subnet-12345678" # Exemplo de sub-rede
  
  # Script de inicialização (opcional)
  user_data = <<-EOF
              #!/bin/bash
              sudo apt-get update
              sudo apt-get install -y nginx
              sudo systemctl start nginx
              sudo systemctl enable nginx
              EOF
}