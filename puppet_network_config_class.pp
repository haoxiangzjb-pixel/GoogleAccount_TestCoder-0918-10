# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = $facts['networking']['ip'],
  $netmask = $facts['networking']['netmask'],
  $gateway = $facts['networking']['default_gateway'],
  $dns_servers = $facts['networking']['dns']['nameservers'],
  $dhcp = false
) {
  
  # Configure network interface
  if $dhcp == false {
    # Static IP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  } else {
    # DHCP configuration
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hosts file
  file { '/etc/hosts':
    ensure  => file,
    source  => 'puppet:///modules/puppet_network_config/hosts',
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define resource for managing individual network interfaces
define puppet_network_config::interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Boolean $onboot = true,
  String $method = 'static'
) {
  # Create network configuration file for the interface
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    content => template('puppet_network_config/ifcfg.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-scripts'],
    notify  => Service['network'],
  }
}