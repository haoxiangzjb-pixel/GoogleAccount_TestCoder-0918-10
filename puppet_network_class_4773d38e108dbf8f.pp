# Puppet class for network configuration
class puppet_network_class_4773d38e108dbf8f (
  String $interface = $facts['networking']['primary'],
  String $ip_address = $facts['networking']['ip'],
  String $netmask = $facts['networking']['netmask'],
  String $gateway = $facts['networking']['default_gateway'],
  Array[String] $dns_servers = $facts['networking']['dns']['nameservers'],
) {
  # Configure network interface
  network::interface { $interface:
    ipaddress => $ip_address,
    netmask   => $netmask,
    gateway   => $gateway,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_class_4773d38e108dbf8f/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure static routes if needed
  if $gateway != '' {
    route { 'default':
      ensure    => present,
      gateway   => $gateway,
      interface => $interface,
    }
  }

  # Ensure network service is running
  service { 'network':
    ensure  => running,
    enable  => true,
    require => [
      Network::Interface[$interface],
      File['/etc/resolv.conf'],
    ],
  }
}

# Alternative implementation using a more direct approach
class puppet_network_class_4773d38e108dbf8f_direct (
  String $interface = $facts['networking']['primary'],
  String $ip_address = $facts['networking']['ip'],
  String $netmask = $facts['networking']['netmask'],
  String $gateway = $facts['networking']['default_gateway'],
) {
  # Configure network interface using exec resources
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