resource "server_instance" "example" {
  name         = "web-server-instance"
  size         = "t3.medium"
  image_id     = "ami-12345678"
  key_pair     = "my-key-pair"
  
  network_interface {
    subnet_id       = "subnet-12345"
    security_groups = ["sg-12345"]
  }
  
  tags = {
    Name = "WebServer"
    Environment = "production"
  }
}