Rails.application.routes.draw do
  # Devise pour les utilisateurs (admin)
  devise_for :users

  # Endpoint pour health check
  get "up" => "rails/health#show", as: :rails_health_check

  # API versionnée pour Events
  namespace :api do
    namespace :v1 do
      post 'login', to: 'sessions#create'
      resources :events
    end
  end

  # root path (optionnel)
  # root "posts#index"
end
