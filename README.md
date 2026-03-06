# puppet-etckeeper

Puppet module to manage [etckeeper](https://etckeeper.branchable.com/) for keeping `/etc` under git version control.

## Usage

### Basic

```puppet
include etckeeper
```

### With git user configuration

```puppet
class { 'etckeeper':
  vcs_user_name  => 'root',
  vcs_user_email => 'root@example.com',
}
```

### With custom gitignore entries

```puppet
class { 'etckeeper':
  gitignore_entries => [
    '*.secret',
    'ssl/private/',
  ],
}
```

### Disable daily autocommits

```puppet
class { 'etckeeper':
  avoid_daily_autocommits => true,
}
```

### Push to remote after commit

```puppet
class { 'etckeeper':
  push_remotes => ['origin'],
}
```

## Requirements

- Puppet >= 8.0.0
- [puppetlabs/stdlib](https://forge.puppet.com/puppetlabs/stdlib) >= 8.0.0

## Supported Operating Systems

- RedHat / CentOS / Rocky / AlmaLinux / OracleLinux 8, 9
- Debian 11, 12
- Ubuntu 22.04, 24.04
- SLES 15
- Archlinux

On RHEL-based systems, the EPEL repository is required as etckeeper is not available in the base repositories.

## Reference

See [REFERENCE.md](REFERENCE.md) for the full parameter reference.

## License

This module is licensed under the [MIT License](LICENSE).
