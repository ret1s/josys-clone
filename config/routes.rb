Rails.application.routes.draw do
  resources :integration_users
  resources :apps
  resources :integrations do
    collection do
      get "user_integrations"
    end
  end
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "example/index"

  # App Integration endpoints
  # Datadog
  get "datadog/new", to: "datadog#new"
  post "datadog/create", to: "datadog#create"
  post "datadog/disable", to: "datadog#disable_user", as: :datadog_disable_user
  post "datadog/:id/refresh", to: "datadog#refresh", as: :datadog_refresh_integration
  patch "datadog/update", to: "datadog#update_user", as: :datadog_update_user
  post "datadog/update/:id", to: "datadog#edit_user", as: :edit_datadog_user
  # Bitbucket
  get "bitbucket/new", to: "bitbucket#new"
  post "bitbucket/create", to: "bitbucket#create"
  post "bitbucket/users", to: "bitbucket#get_all_users"
  post "bitbucket/:id/refresh", to: "bitbucket#refresh", as: :bitbucket_refresh_integration
  # Integration endpoints
  get "integrations/:app_id", to: "integrations#user_integrations"
  get "integrations/:id/users", to: "integrations#integration_users"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "services-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  devise_scope :user do
    root to: "devise/sessions#new"
    get "/users/sign_out" => "devise/sessions#destroy", as: :custom_destroy_user_session
  end
end
