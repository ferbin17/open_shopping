# frozen_string_literal: true

Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  resources :items do
    member do
      patch :adjust_stock
    end
  end
  resources :brands
  resources :categories

  resources :cart, only: :index do
    collection do
      post :add_item, :remove_item
      delete :remove_all
    end
  end

  # Defines the root path route ("/")
  root 'cart#index'
end
