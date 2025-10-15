# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-networking'],
  }
  
  # Set static IP configuration
  file { '/etc/hosts':
    ensure  => file,
    content => template('puppet_network_config/hosts.erb'),
    require => Package['net-tools'],
  }
  
  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    require => $dns_servers,
  }
  
  # Execute command to restart networking service
  exec { 'restart-networking':
    command     => '/sbin/service networking restart',
    refreshonly => true,
  }
  
  # Install required packages
  package { ['net-tools', 'network-manager']:
    ensure => installed,
  }
  
  # Network interface resource (example for Linux systems)
  exec { "configure_interface_${interface}":
    command => "/bin/bash -c 'echo auto ${interface} >> /etc/network/interfaces && echo iface ${interface} inet static >> /etc/network/interfaces && echo address ${ip_address} >> /etc/network/interfaces && echo netmask ${netmask} >> /etc/network/interfaces && echo gateway ${gateway} >> /etc/network/interfaces'",
    creates => "/etc/network/interfaces.d/${interface}",
    require => Package['network-manager'],
    notify  => Exec['restart-networking'],
  }
}

# Define resource for individual network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask = '255.255.255.0',
  $gateway = undef,
  $dns_servers = [],
  $ensure = 'present'
) {
  # Create configuration file for the interface
  if $ensure == 'present' {
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => "
auto ${name}
iface ${name} inet static
address ${ip_address}
netmask ${netmask}
${if $gateway != undef { 'gateway ${gateway}' }}
",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  } else {
    file { "/etc/network/interfaces.d/${name}":
      ensure => absent,
    }
  }
}