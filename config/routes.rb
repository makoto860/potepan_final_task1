Rails.application.routes.draw do
  get 'products/show'
  mount Spree::Core::Engine, at: '/spree'

  root to: 'home#index'
  resources :cart, only: :index, controller: 'cart'

  get 'products/:id', to: 'products#show', as: 'product'
  resources :products, only: [:snow]
end
