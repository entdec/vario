$:.push File.expand_path('lib', __dir__)

# Maintain your gem's version:
require 'vario/version'

# Describe your gem and declare its dependencies:
Gem::Specification.new do |s|
  s.name        = 'vario'
  s.version     = Vario::VERSION
  s.authors     = ['Andre Meij']
  s.email       = ['andre@itsmeij.com']
  s.homepage    = 'https://github.com/entdec/vario'
  s.summary     = 'Vario adds custom runtime configuration to your Rails app.'
  s.license     = 'MIT'

  s.files = Dir['{app,config,db,lib}/**/*', 'MIT-LICENSE', 'Rakefile', 'README.md']

  s.add_runtime_dependency 'entdec-view_components', '>= 0.3'
  s.add_runtime_dependency 'form_components', '>= 0.1.9'
  s.add_runtime_dependency 'grape'
  s.add_runtime_dependency 'hotwire_combobox', '>= 0.4'
  s.add_runtime_dependency 'grape-swagger', '>= 0.33'
  s.add_runtime_dependency 'importmap-rails', '>= 2'
  s.add_runtime_dependency 'liquid', '>= 5.5', '< 6'
  s.add_runtime_dependency 'liquidum', '>= 1.3'
  s.add_runtime_dependency 'positioning', '~> 0.4'
  s.add_runtime_dependency 'pundit', '>= 2.3'
  s.add_runtime_dependency 'rails', '>= 7.1'

  s.add_development_dependency 'pg'
  s.add_development_dependency 'pry'
end
