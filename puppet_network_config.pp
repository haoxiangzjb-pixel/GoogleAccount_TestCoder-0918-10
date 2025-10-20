# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = $facts['networking']['ip'],
  $netmask = $facts['networking']['netmask'],
  $gateway = $facts['networking']['default_gateway'],
  $dns_servers = $facts['networking']['dns']['nameservers']

  # Example network configuration using the network module
  # This assumes the puppetlabs-network module is installed
  
  # Configure network interface
  network::interface { $interface:
    ipaddress => $ip_address,
    netmask   => $netmask,
    gateway   => $gateway,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Example of configuring static routes if needed
  # network::route { 'example_route':
  #   ensure     => present,
  #   destination => '10.0.0.0',
  #   gateway    => $gateway,
  #   interface  => $interface,
  # }
}

# Alternative implementation using a more direct approach
class puppet_network_config_direct {
  # Parameters
  $interface = $facts['networking']['primary'],
  $ip_address = $facts['networking']['ip'],
  $netmask = $facts['networking']['netmask'],
  $gateway = $facts['networking']['default_gateway'],
  $dns_servers = $facts['networking']['dns']['nameservers']

  # Configure network interface using exec resources
  # This is a more generic approach that works without specific modules
  
  # Example for configuring an interface with static IP
  # This would be customized based on the operating system
  exec { "configure_interface_${interface}":
    command => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif  => "/bin/expr '${ip_address}' : '[0-9]' >/dev/null",
    require => Package['net-tools'],
  }

  # Ensure network service is running
  service { 'network':
    ensure => running,
    enable => true,
  }
}