# Puppet manifest to install Apache web server
class apache_install {
  package { 'httpd':
    ensure => installed,
  }

  service { 'httpd':
    ensure  => running,
    enable  => true,
    require => Package['httpd'],
  }

  # Open port 80 in firewall (for CentOS/RHEL/Fedora)
  exec { 'open_http_port':
    command     => '/usr/sbin/iptables -I INPUT -p tcp --dport 80 -j ACCEPT',
    onlyif      => '/usr/sbin/iptables -L INPUT | grep -q "dpt:80"',
    require     => Package['httpd'],
    notify      => Service['httpd'],
  }
}

# Apply the class
include apache_install