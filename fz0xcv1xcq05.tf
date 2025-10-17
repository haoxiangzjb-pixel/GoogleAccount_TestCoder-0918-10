resource "null_resource" "virtual_machine" {
  # This is a placeholder resource for a virtual machine.
  # In a real scenario, you would use a specific resource like aws_instance, azurerm_virtual_machine, etc.
  triggers = {
    always_run = "${timestamp()}"
  }
}