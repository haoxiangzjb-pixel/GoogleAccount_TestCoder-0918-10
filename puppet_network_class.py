import random
import string
from typing import Dict, Optional, List


class Puppet:
    """
    A class for network configuration management.
    Provides methods to set up and manage network settings.
    """
    
    def __init__(self, name: str = None):
        """
        Initialize the Puppet instance.
        
        Args:
            name: Optional name for the Puppet instance
        """
        self.name = name or self._generate_random_name()
        self.network_config = {}
        self.interfaces = []
    
    def _generate_random_name(self) -> str:
        """Generate a random name for the Puppet instance."""
        letters = string.ascii_lowercase
        return f"puppet_{''.join(random.choice(letters) for _ in range(8))}"
    
    def configure_interface(self, interface_name: str, ip_address: str, netmask: str = "255.255.255.0", 
                           gateway: str = None, dns_servers: List[str] = None) -> bool:
        """
        Configure a network interface.
        
        Args:
            interface_name: Name of the network interface (e.g., eth0)
            ip_address: IP address to assign
            netmask: Subnet mask
            gateway: Default gateway (optional)
            dns_servers: List of DNS servers (optional)
            
        Returns:
            True if configuration was successful, False otherwise
        """
        try:
            interface_config = {
                "ip_address": ip_address,
                "netmask": netmask,
                "gateway": gateway,
                "dns_servers": dns_servers or []
            }
            
            self.network_config[interface_name] = interface_config
            if interface_name not in self.interfaces:
                self.interfaces.append(interface_name)
                
            print(f"Configured interface {interface_name}")
            return True
        except Exception as e:
            print(f"Failed to configure interface {interface_name}: {e}")
            return False
    
    def configure_dhcp(self, interface_name: str, dns_servers: List[str] = None) -> bool:
        """
        Configure a network interface to use DHCP.
        
        Args:
            interface_name: Name of the network interface
            dns_servers: List of DNS servers to use with DHCP
            
        Returns:
            True if configuration was successful, False otherwise
        """
        try:
            interface_config = {
                "dhcp": True,
                "dns_servers": dns_servers or []
            }
            
            self.network_config[interface_name] = interface_config
            if interface_name not in self.interfaces:
                self.interfaces.append(interface_name)
                
            print(f"Configured interface {interface_name} for DHCP")
            return True
        except Exception as e:
            print(f"Failed to configure DHCP for interface {interface_name}: {e}")
            return False
    
    def remove_interface(self, interface_name: str) -> bool:
        """
        Remove a network interface configuration.
        
        Args:
            interface_name: Name of the network interface to remove
            
        Returns:
            True if removal was successful, False otherwise
        """
        try:
            if interface_name in self.network_config:
                del self.network_config[interface_name]
                if interface_name in self.interfaces:
                    self.interfaces.remove(interface_name)
                print(f"Removed configuration for interface {interface_name}")
                return True
            return False
        except Exception as e:
            print(f"Failed to remove interface {interface_name}: {e}")
            return False
    
    def get_interface_config(self, interface_name: str) -> Optional[Dict]:
        """
        Get the configuration for a specific interface.
        
        Args:
            interface_name: Name of the network interface
            
        Returns:
            Configuration dictionary or None if interface doesn't exist
        """
        return self.network_config.get(interface_name)
    
    def list_interfaces(self) -> List[str]:
        """
        List all configured network interfaces.
        
        Returns:
            List of interface names
        """
        return self.interfaces.copy()
    
    def save_config(self, filename: str = None) -> bool:
        """
        Save the network configuration to a file.
        
        Args:
            filename: Name of the file to save to. If None, generates a random name.
            
        Returns:
            True if save was successful, False otherwise
        """
        import json
        
        if not filename:
            # Generate a random filename with .json extension
            random_part = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(10))
            filename = f"network_config_{random_part}.json"
        
        try:
            with open(filename, 'w') as f:
                json.dump({
                    "puppet_name": self.name,
                    "network_config": self.network_config,
                    "interfaces": self.interfaces
                }, f, indent=2)
            print(f"Configuration saved to {filename}")
            return True
        except Exception as e:
            print(f"Failed to save configuration: {e}")
            return False
    
    def load_config(self, filename: str) -> bool:
        """
        Load network configuration from a file.
        
        Args:
            filename: Name of the file to load from
            
        Returns:
            True if load was successful, False otherwise
        """
        import json
        
        try:
            with open(filename, 'r') as f:
                data = json.load(f)
                self.name = data.get("puppet_name", self._generate_random_name())
                self.network_config = data.get("network_config", {})
                self.interfaces = data.get("interfaces", [])
            print(f"Configuration loaded from {filename}")
            return True
        except Exception as e:
            print(f"Failed to load configuration: {e}")
            return False
    
    def apply_config(self) -> bool:
        """
        Apply the network configuration to the system.
        Note: This is a simulation - actual implementation would require system-level operations.
        
        Returns:
            True if configuration was applied successfully, False otherwise
        """
        print(f"Applying network configuration for Puppet: {self.name}")
        for interface, config in self.network_config.items():
            print(f"  Configuring {interface}: {config}")
        # In a real implementation, this would execute system commands to apply the network configuration
        return True


# Example usage:
if __name__ == "__main__":
    # Create a Puppet instance
    puppet = Puppet()
    
    # Configure some interfaces
    puppet.configure_interface("eth0", "192.168.1.100", "255.255.255.0", "192.168.1.1", ["8.8.8.8", "8.8.4.4"])
    puppet.configure_dhcp("wlan0", ["1.1.1.1", "1.0.0.1"])
    
    # List configured interfaces
    print("Configured interfaces:", puppet.list_interfaces())
    
    # Save configuration to a file with random name
    puppet.save_config()