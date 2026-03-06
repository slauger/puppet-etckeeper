# puppet-etckeeper

[![License](https://img.shields.io/github/license/slauger/puppet-etckeeper.svg)](https://github.com/slauger/puppet-etckeeper/blob/main/LICENSE)
[![Build Status](https://github.com/slauger/puppet-etckeeper/actions/workflows/ci.yml/badge.svg)](https://github.com/slauger/puppet-etckeeper/actions/workflows/ci.yml)

## Table of Contents

1. [Overview](#overview)
1. [Module Description](#module-description)
1. [Setup - The basics of getting started with etckeeper](#setup)
    - [What etckeeper affects](#what-etckeeper-affects)
    - [Setup requirements](#setup-requirements)
    - [Beginning with etckeeper](#beginning-with-etckeeper)
1. [Usage - Configuration options and additional functionality](#usage)
1. [Reference](#reference)
1. [Limitations](#limitations)
1. [Copyright and License](#copyright-and-license)

## Overview

Manage [etckeeper](https://etckeeper.branchable.com/) to keep `/etc` under git version control.

## Module Description

This module installs and configures etckeeper with git as the version control backend.
etckeeper automatically commits changes to `/etc` on package installations and provides
a daily cronjob for uncommitted changes.

## Setup

### What etckeeper affects

- The `etckeeper` and `git` packages.
- The etckeeper configuration file at `/etc/etckeeper/etckeeper.conf`.
- Initializes a git repository in `/etc` via `etckeeper init`.
- Optionally configures git user name and email in `/etc/.git/config`.
- Optionally manages additional entries in `/etc/.gitignore`.

### Setup requirements

Please review `metadata.json` for a list of requirements.

On RHEL-based systems, the EPEL repository is required as etckeeper is not
available in the base repositories.

### Beginning with etckeeper

`include etckeeper` is all you need to get it running.

## Usage

All interaction with the etckeeper module can be done through the main etckeeper class.

### I just want etckeeper, what's the minimum I need?

```puppet
include etckeeper
```

### I'd like to set a git user for commits

```puppet
class { 'etckeeper':
  vcs_user_name  => 'root',
  vcs_user_email => 'root@example.com',
}
```

### I'd like to add custom gitignore entries

```puppet
class { 'etckeeper':
  gitignore_entries => [
    '*.secret',
    'ssl/private/',
  ],
}
```

### I'd like to disable daily autocommits

```puppet
class { 'etckeeper':
  avoid_daily_autocommits => true,
}
```

### I'd like to push to a remote after each commit

```puppet
class { 'etckeeper':
  push_remotes => ['origin'],
}
```

### I'd like to pass additional options to git commit

```puppet
class { 'etckeeper':
  git_commit_options => '--no-gpg-sign',
}
```

## Reference

Reference documentation is generated using
[puppet-strings](https://puppet.com/docs/puppet/latest/puppet_strings.html)
and available in [REFERENCE.md](REFERENCE.md).

## Limitations

See `metadata.json` for supported and tested operating systems.

## Copyright and License

This module is distributed under the [MIT License](LICENSE).
