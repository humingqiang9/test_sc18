# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface_name = $facts['networking']['primary']
  $ip_address = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['dhcp_servers'][0] ? {
    undef => '192.168.1.1',  # default gateway
    default => $facts['networking']['dhcp_servers'][0]
  }

  # Network configuration parameters
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  $domain_name = 'localdomain'

  # Manage network interface configuration
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart_network'],
  }

  # Install required network packages
  package { ['net-tools', 'network-manager']:
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => "/etc/init.d/networking restart",
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('puppet_network_config/resolv.conf.epp'),
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "${facts['hostname']}\n",
  }
}

# Define a defined type for additional network interfaces
define puppet_network_config::interface(
  String $ip,
  String $netmask = '255.255.255.0',
  Boolean $enable = true,
) {
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/additional_interface.erb'),
  }
}