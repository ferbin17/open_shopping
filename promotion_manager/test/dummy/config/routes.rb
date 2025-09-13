# frozen_string_literal: true

Rails.application.routes.draw do
  mount PromotionManager::Engine => '/promotion_manager'
end
