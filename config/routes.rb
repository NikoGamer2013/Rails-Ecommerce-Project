Rails.application.routes.draw do
  root 'products#index'
  
  resources :users, only: [:new, :create]
  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy'
  
  resources :products, only: [:index, :show]
  
  get 'cart', to: 'cart#show'
  post 'cart/add', to: 'cart#add_item'
  patch 'cart/update', to: 'cart#update_item'
  delete 'cart/remove/:product_id', to: 'cart#remove_item', as: 'remove_from_cart'
  delete 'cart/clear', to: 'cart#clear', as: 'clear_cart'
  
  resources :orders, only: [:new, :create, :show]
  
  get 'admin', to: 'admin#dashboard', as: 'admin_dashboard'
  namespace :admin do
    resources :products
  end
end