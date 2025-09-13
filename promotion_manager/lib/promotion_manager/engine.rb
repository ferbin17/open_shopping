# frozen_string_literal: true

module PromotionManager
  class Engine < ::Rails::Engine
    isolate_namespace PromotionManager

    initializer 'promotion_manager.assets.precompile' do |app|
      # Add app/javascript folder to asset paths for precompilation and serving
      app.config.assets.paths << root.join('app/javascript').to_s
      paths.add 'app/javascript', eager_load: true
    end

    initializer 'promotion_manager.extend_models' do
      ActiveSupport.on_load(:active_record) do
        ::Item.prepend ::PromotionManager::ItemOverride
      end
    end

    initializer 'promotion_manager.action_controller' do
      ActiveSupport.on_load :action_controller do
        layout 'application'
      end
    end

    initializer 'promotion_manager.extend_services' do
      ActiveSupport.on_load(:after_initialize) do
        ::Cart::ItemValidatorService.prepend ::PromotionManager::Cart::ItemValidatorServiceOverride
      end
    end
  end
end
