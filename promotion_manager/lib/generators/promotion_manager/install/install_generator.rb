# frozen_string_literal: true

module PromotionManager
  class InstallGenerator < Rails::Generators::Base
    source_root PromotionManager::Engine.root.join('app', 'javascript', 'controllers')
    desc 'Mounts PromotionManager engine and copies Stimulus controllers to host app'

    def add_routes
      route "mount PromotionManager::Engine => '/'"
    end

    def copy_stimulus_controllers
      directory 'promotion_manager', 'app/javascript/controllers/promotion_manager'
    end
  end
end
