Rails.application.routes.draw do
  devise_for :users
  
  resource :profile,
    only: [:show, :edit, :update]

  root "home#index"

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :seller do
    root "dashboard#index"

    resources :services

    resources :orders,
            only: [:index, :show, :update]
  end

  namespace :seller do
    resources :services
  end

  resources :services,
          only: [:index, :show]

  resources :cart_items,
          only: [:index, :create, :destroy]

  resources :orders,
          only: [:index, :show, :create]

  resources :orders do
  resources :reviews,
            only: [:new, :create]
end

  resources :orders do
  resource :requirement,
           only: [:new, :create]
  end
  resources :sellers,
          only: [:show]
end