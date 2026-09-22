require_relative 'lib/myropay/version'

Gem::Specification.new do |spec|
  spec.name          = 'myropay'
  spec.version       = Myropay::VERSION
  spec.summary       = 'Official Ruby library for the MyroPay API'
  spec.description   = 'Create and verify MyroPay checkout charges from Ruby. No dependencies beyond the standard library.'
  spec.homepage      = 'https://dev.myropay.com'
  spec.license       = 'MIT'
  spec.authors       = ['MyroPay']
  spec.files         = Dir['lib/**/*.rb', "README.md"]
  spec.require_paths = ['lib']
  spec.required_ruby_version = '>= 2.6'
  spec.metadata = {
    'source_code_uri' => 'https://github.com/myropayme/myropay-ruby',
    'documentation_uri' => 'https://dev.myropay.com',
    'rubygems_mfa_required' => 'true'
  }
end
