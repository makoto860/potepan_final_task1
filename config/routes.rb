Rails.application.routes.draw do
  mount Spree::Core::Engine, at: '/spree'

  #get 'products/:id', to:'potepan/products#show', as: 'product'
  resources :products, controller: "potepan/products", only: [:show]
  root to: 'potepan/products#show'
  resources :cart, only: :index, controller: 'cart'
end
