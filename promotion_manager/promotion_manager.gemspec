# frozen_string_literal: true

require_relative 'lib/promotion_manager/version'

Gem::Specification.new do |spec|
  spec.name        = 'promotion_manager'
  spec.version     = PromotionManager::VERSION
  spec.authors     = ['ferbin17']
  spec.email       = ['ferbin17@gmail.com']
  spec.homepage    = 'https://www.github.com/ferbin17'
  spec.summary     = 'Summary of PromotionManager.'
  spec.description = 'Description of PromotionManager.'

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata['allowed_push_host'] = "Set to 'http://mygemserver.com'"

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://www.github.com/ferbin17'
  spec.metadata['changelog_uri'] = 'https://www.github.com/ferbin17'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir['{app,config,db,lib}/**/*', 'MIT-LICENSE', 'Rakefile', 'README.md']
  end

  spec.add_dependency 'rails', '>= 7.1.5.2'
end
