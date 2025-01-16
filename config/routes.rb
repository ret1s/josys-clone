Rails.application.routes.draw do
  devise_for :users
  resources :app_catalogs
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "example/index"
  get "datadog/users", to: "datadog#index"
  get "datadog/active_users", to: "datadog#active_users"
  put "datadog/users/:id", to: "datadog#disable_users"
  get "bitbucket/users", to: "bitbucket#index"
  root to: "home#index"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "services-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
