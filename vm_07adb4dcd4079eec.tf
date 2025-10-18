# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - you would specify the actual cloud provider here
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (using a generic format)
# This example uses AWS as an example provider
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# If using Google Cloud Platform
/*
resource "google_compute_instance" "example_vm" {
  name         = "example-vm"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"

    access_config {
      # Include this section to give the VM an external IP address
    }
  }
}
*/

# If using Azure
/*
resource "azurerm_virtual_machine" "example_vm" {
  name                  = "example-vm"
  location              = "East US"
  resource_group_name   = "example-resource-group"
  network_interface_ids = ["example-network-interface-id"]
  vm_size               = "Standard_B1s"

  storage_os_disk {
    name              = "example-os-disk"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  os_profile {
    computer_name  = "example-vm"
    admin_username = "adminuser"
  }

  os_profile_linux_config {}

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
}
*/