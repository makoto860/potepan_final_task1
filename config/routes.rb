Rails.application.routes.draw do
  mount Spree::Core::Engine, at: '/spree'

  #root to: 'home#index'
  root to: 'products#show'

  resources :products, only: [:show]
  resources :cart, only: :index, controller: 'cart'
end
