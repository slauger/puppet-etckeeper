source 'https://rubygems.org'

group :test do
  gem 'voxpupuli-test', '~> 9.0', require: false
  gem 'puppet_metadata', '~> 4.0', require: false
end

group :development do
  gem 'guard-rake', require: false
end

group :system_tests do
  gem 'voxpupuli-acceptance', '~> 3.0', require: false
end

group :release do
  gem 'voxpupuli-release', '~> 3.0', require: false
end

gem 'rake', require: false
gem 'puppet', ENV.fetch('PUPPET_GEM_VERSION', '>= 8'), require: false
