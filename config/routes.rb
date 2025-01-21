Rails.application.routes.draw do
  devise_for :users
  resources :app_catalogs
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "example/index"

  get "current_user", to: "datadog#get_current_user"

  scope "api" do
    # App Integration endpoints
    post "datadog/integrate", to: "datadog#integrate"
    post "datadog/disable", to: "datadog#disable_user"
    post "datadog/test", to: "datadog#get_user_test"
    post "bitbucket/users", to: "bitbucket#get_all_users"
    # App Catalog endpoints
    post "app_catalogs", to: "app_catalogs#create"
    # Integration endpoints
    resources :integration, only: [ :new, :create, :destroy ]
    get "integrations/:app_id", to: "integration#user_integrations"
    get "integrations/:id/users", to: "integration#integration_users"
  end

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "services-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  devise_scope :user do
    root to: "devise/sessions#new"
    get "/users/sign_out" => "devise/sessions#destroy", as: :custom_destroy_user_session
  end
end
