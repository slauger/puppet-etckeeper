# @api private
class etckeeper::install {
  package { $etckeeper::package_name:
    ensure => $etckeeper::package_ensure,
  }

  if $etckeeper::manage_git_package {
    package { $etckeeper::git_package_name:
      ensure => 'present',
    }
  }
}
