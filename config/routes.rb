Rails.application.routes.draw do
  mount Spree::Core::Engine, at: '/spree'

  root to: 'home#index'
  resources :cart, only: :index, controller: 'cart'

  get 'products/:id', to: 'products#show'
  resources :products, only: [:show]
end
