Rails.application.routes.draw do
  devise_for :users
  resources :app_catalogs
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "example/index"
  get "datadog/users", to: "datadog#index"
  get "bitbucket/users", to: "bitbucket#index"
  post "api/app_catalogs", to: "app_catalogs#create"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "services-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  devise_scope :user do
    root to: "devise/sessions#new"
    get "/users/sign_out" => "devise/sessions#destroy", as: :custom_destroy_user_session
  end
end
