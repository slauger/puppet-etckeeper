# @api private
class etckeeper::config {
  file { $etckeeper::conf_dir:
    ensure => 'directory',
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }

  file { "${etckeeper::conf_dir}/etckeeper.conf":
    ensure  => 'file',
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('etckeeper/etckeeper.conf.epp'),
  }

  exec { 'etckeeper init':
    command => 'etckeeper init',
    creates => '/etc/.git',
    path    => $facts['path'],
    require => File["${etckeeper::conf_dir}/etckeeper.conf"],
  }

  $etckeeper::gitignore_entries.each |String $entry| {
    file_line { "/etc/.gitignore ${entry}":
      ensure  => 'present',
      path    => '/etc/.gitignore',
      line    => $entry,
      require => Exec['etckeeper init'],
    }
  }

  if $etckeeper::vcs_user_name {
    exec { 'etckeeper git config user.name':
      command => "git config -f /etc/.git/config user.name '${etckeeper::vcs_user_name}'",
      unless  => "test \"$(git config -f /etc/.git/config user.name)\" = '${etckeeper::vcs_user_name}'",
      path    => $facts['path'],
      require => Exec['etckeeper init'],
    }
  }

  if $etckeeper::vcs_user_email {
    exec { 'etckeeper git config user.email':
      command => "git config -f /etc/.git/config user.email '${etckeeper::vcs_user_email}'",
      unless  => "test \"$(git config -f /etc/.git/config user.email)\" = '${etckeeper::vcs_user_email}'",
      path    => $facts['path'],
      require => Exec['etckeeper init'],
    }
  }
}
