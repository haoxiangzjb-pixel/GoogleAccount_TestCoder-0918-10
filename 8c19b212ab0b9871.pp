class { 'apache': }

apache::vhost { 'example.com':
  port        => '80',
  docroot     => '/var/www/example.com',
  docroot_owner => 'www-data',
  docroot_group => 'www-data',
}

service { 'apache2':
  ensure => running,
  enable => true,
  require => Class['apache'],
}
