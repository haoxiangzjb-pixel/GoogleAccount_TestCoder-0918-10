class { 'apache': }

apache::vhost { 'example.com':
  port    => 80,
  docroot => '/var/www/example.com',
}

file { '/var/www/example.com':
  ensure  => directory,
  owner   => 'www-data',
  group   => 'www-data',
  require => Class['apache'],
}

service { 'apache2':
  ensure   => running,
  enable   => true,
  require  => Class['apache'],
}
