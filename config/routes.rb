Rails.application.routes.draw do
  resources :employees, only: [:index, :new, :create] do
    collection do
      get "integration_accounts"
    end
  end
  resources :integration_users, only: [:index]
  resources :apps
  resources :integrations, only: [:edit, :update, :destroy] do
    resources :datadog_accounts, only: [:update, :edit] do
      collection do
        post "refresh", to: "datadog_accounts#refresh", as: "refresh"
        post "disable", to: "datadog_accounts#disable", as: "disable"
      end
    end
    resources :google_accounts, only: [:update, :edit] do
      collection do
        post "make_admin", to: "google_accounts#make_admin", as: "make_admin"
        post "refresh", to: "google_accounts#refresh", as: "refresh"
        post "view_app_usage", to: "google_accounts#view_app_usage", as: "view_app_usage"
        post "view_app_usage_all", to: "google_accounts#view_app_usage_all", as: "view_app_usage_all"
      end
    end
    collection do
      get "user_integrations"
    end
  end

  resources :datadog_integrations, only: [:new, :create]
  resources :bitbucket_integrations, only: [:new, :create]
  post "integrations/:integration_id/bitbucket_accounts/refresh", to: "bitbucket_accounts#refresh", as: "refresh_integration_bitbucket_accounts"
  resources :google_integrations, only: [:new, :create]
  get "oauth2callback", to: "google_integrations#oauth2callback"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "services-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  devise_for :users
  devise_scope :user do
    root to: "devise/sessions#new"
    get "/users/sign_out" => "devise/sessions#destroy", as: :custom_destroy_user_session
  end
end
