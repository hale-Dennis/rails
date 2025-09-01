Rails.application.routes.draw do

  mount ActiveStorage::Engine => '/rails/active_storage'
  namespace :api do
    namespace :v1 do
      post "/login", to: "sessions#create"
      post "/users", to:  "users#create"
      get "/users", to:  "users#index"
      resources :products
    end
  end
  get "up" => "rails/health#show", as: :rails_health_check
end
