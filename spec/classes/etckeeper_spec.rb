# frozen_string_literal: true

require 'spec_helper'

describe 'etckeeper' do
  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts }

      context 'with defaults' do
        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_class('etckeeper') }
        it { is_expected.to contain_class('etckeeper::install') }
        it { is_expected.to contain_class('etckeeper::config') }
        it { is_expected.to contain_package('etckeeper').with_ensure('present') }
        it { is_expected.to contain_package('git').with_ensure('present') }
        it { is_expected.to contain_file('/etc/etckeeper').with_ensure('directory') }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_ensure('file') }
        it { is_expected.to contain_exec('etckeeper init').with_creates('/etc/.git') }

        it { is_expected.not_to contain_exec('etckeeper git config user.name') }
        it { is_expected.not_to contain_exec('etckeeper git config user.email') }
      end

      context 'with manage_git_package => false' do
        let(:params) { { manage_git_package: false } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_package('etckeeper') }
        it { is_expected.not_to contain_package('git') }
      end

      context 'with vcs_user_name and vcs_user_email' do
        let(:params) do
          {
            vcs_user_name: 'root',
            vcs_user_email: 'root@example.com',
          }
        end

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_exec('etckeeper git config user.name') }
        it { is_expected.to contain_exec('etckeeper git config user.email') }
      end

      context 'with git_commit_options' do
        let(:params) { { git_commit_options: '--no-gpg-sign' } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_content(%r{GIT_COMMIT_OPTIONS="--no-gpg-sign"}) }
      end

      context 'with avoid_daily_autocommits => true' do
        let(:params) { { avoid_daily_autocommits: true } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_content(%r{AVOID_DAILY_AUTOCOMMITS=1}) }
      end

      context 'with avoid_special_file_warning => true' do
        let(:params) { { avoid_special_file_warning: true } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_content(%r{AVOID_SPECIAL_FILE_WARNING=1}) }
      end

      context 'with avoid_commit_before_install => true' do
        let(:params) { { avoid_commit_before_install: true } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_content(%r{AVOID_COMMIT_BEFORE_INSTALL=1}) }
      end

      context 'with push_remotes' do
        let(:params) { { push_remotes: ['origin', 'backup'] } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file('/etc/etckeeper/etckeeper.conf').with_content(%r{PUSH_REMOTE="origin backup"}) }
      end

      context 'with gitignore_entries' do
        let(:params) { { gitignore_entries: ['*.secret', 'ssl/private/'] } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_file_line('/etc/.gitignore *.secret').with_line('*.secret') }
        it { is_expected.to contain_file_line('/etc/.gitignore ssl/private/').with_line('ssl/private/') }
      end

      context 'with package_ensure => latest' do
        let(:params) { { package_ensure: 'latest' } }

        it { is_expected.to compile.with_all_deps }
        it { is_expected.to contain_package('etckeeper').with_ensure('latest') }
      end
    end
  end
end
