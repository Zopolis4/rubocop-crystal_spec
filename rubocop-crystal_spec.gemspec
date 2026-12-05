Gem::Specification.new do |spec|
  spec.name     = 'rubocop-crystal_spec'
  spec.summary  = 'A RuboCop extension for converting Ruby spec libraries to Crystal\'s Spec module.'
  spec.version  = '0.0.1'
  spec.license  = 'GPL-3.0-or-later'
  spec.author   = 'Zopolis4'
  spec.email    = 'creatorsmithmdt@gmail.com'
  spec.homepage = 'https://github.com/Zopolis4/rubocop-crystal_spec'

  spec.metadata['default_lint_roller_plugin'] = 'RuboCop::CrystalSpec::Plugin'

  spec.files         = `git ls-files`.split("\n")
  spec.require_paths = ['lib']

  spec.add_dependency 'lint_roller'
  spec.add_dependency 'rubocop', '>= 1.88.0'
end
