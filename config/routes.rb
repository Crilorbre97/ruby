Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"

  # With namespace and not config
  #   /authentication/users/new
  # Remove namespace from route
  #   path: '', as: ''
  #   path to delete /authentication from route
  #   as to not use authentication_users_new...
  namespace :authentication, path: "", as: "" do
      resources :users, only: [ :new, :create ], path: "/register", path_names: { new: "/" }
      resources :sessions, only: [ :new, :create ], path: "/login", path_names: { new: "/" } do
        collection do
          post :logout
        end
      end
  end
  resources :products
  resources :categories, except: [ :show, :new, :edit, :update ]
  resources :favorites, only: [ :create, :destroy, :index ]
  resources :purchases, only: [ :index, :create, :show ] do
    resources :ratings, only: [ :new, :create ]
  end
  resources :users do
    member do
      get :seller_profile
    end
  end
end
