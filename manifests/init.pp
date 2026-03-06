# @summary Manage etckeeper to keep /etc under git version control.
#
# @example Basic usage
#   include etckeeper
#
# @example Setting git user for commits
#   class { 'etckeeper':
#     vcs_user_name  => 'root',
#     vcs_user_email => 'root@example.com',
#   }
#
# @example Adding custom gitignore entries
#   class { 'etckeeper':
#     gitignore_entries => [
#       '*.secret',
#       'ssl/private/',
#     ],
#   }
#
# @param package_name Name of the etckeeper package.
# @param package_ensure Ensure value for the etckeeper package.
# @param git_package_name Name of the git package.
# @param manage_git_package Whether to manage the git package.
# @param vcs_user_name Git user.name for commits in /etc.
# @param vcs_user_email Git user.email for commits in /etc.
# @param git_commit_options Additional options passed to git commit.
# @param avoid_daily_autocommits Disable daily autocommit cronjob.
# @param avoid_special_file_warning Disable warnings about special files.
# @param avoid_commit_before_install Disable auto-commit before package installs.
# @param push_remotes List of remotes to push to after commit.
# @param gitignore_entries Additional patterns to add to /etc/.gitignore.
# @param conf_dir Path to the etckeeper configuration directory.
class etckeeper (
  String                  $package_name,
  String                  $package_ensure,
  String                  $git_package_name,
  Boolean                 $manage_git_package,
  Optional[String[1]]     $vcs_user_name,
  Optional[String[1]]     $vcs_user_email,
  Optional[String]        $git_commit_options,
  Boolean                 $avoid_daily_autocommits,
  Boolean                 $avoid_special_file_warning,
  Boolean                 $avoid_commit_before_install,
  Array[String]           $push_remotes,
  Array[String]           $gitignore_entries,
  Stdlib::Absolutepath    $conf_dir,
) {
  contain etckeeper::install
  contain etckeeper::config

  Class['etckeeper::install'] -> Class['etckeeper::config']
}
