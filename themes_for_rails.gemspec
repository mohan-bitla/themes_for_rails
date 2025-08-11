lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'themes_for_rails/version'

Gem::Specification.new do |gem|
  gem.name          = 'themes_for_rails'
  gem.version       = ThemesForRails::VERSION
  gem.authors       = ['Mohankumar']
  gem.email         = ['mkmmslearn@gmail.com']
  gem.description   = 'Themes for Rails with Rails 7 & 8 support'
  gem.summary       = 'A gem for adding theme support to Rails applications'
  gem.homepage      = 'https://github.com/yourusername/themes_for_rails'
  gem.license       = 'MIT'

  gem.files         = `git ls-files`.split($/)
  gem.executables   = gem.files.grep(%r{^bin/}) { |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.require_paths = ['lib']

  # Rails 7 & 8 compatibility
  gem.add_dependency 'actionpack', '>= 7.0', '< 9.0'
  gem.add_dependency 'activesupport', '>= 7.0', '< 9.0'
  gem.add_dependency 'rails', '>= 7.0', '< 9.0'

  # Development dependencies
  gem.add_development_dependency 'bundler', '>= 2.0'
  gem.add_development_dependency 'rake', '>= 13.0'
  gem.add_development_dependency 'rspec', '~> 3.0'
  gem.add_development_dependency 'rspec-rails'
  gem.required_ruby_version = '>= 3.0.0'
end
