# Puppet manifest to install Nginx server

class nginx {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure  => running,
    enable  => true,
    require => Package['nginx'],
  }

  # Optional: Manage the default configuration file
  file { '/etc/nginx/sites-available/default':
    ensure  => file,
    require => Package['nginx'],
  }
}

# Apply the class
include nginx
