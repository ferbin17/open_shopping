# frozen_string_literal: true

RAILS_ENGINES = %w[
  ActionView::Railtie
  ActiveStorage::Engine
  ActionCable::Engine
  ActionMailbox::Engine
  ActionText::Engine
  Importmap::Engine
  Turbo::Engine
  Stimulus::Engine
].freeze

USER_ENGINES = Rails::Engine.subclasses.map(&:instance).reject do |engine|
  RAILS_ENGINES.include?(engine.class.name)
end

USER_ENGINES.each do |engine|
  Rails.application.config.assets.paths += engine.paths['app/assets'].existent
  if engine.paths['app/javascript'].present?
    Rails.application.config.assets.paths += engine.paths['app/javascript'].existent
  end
end
