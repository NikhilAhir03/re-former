Rails.application.routes.draw do
  # Health check used by load balancers and uptime monitors.
  get "up" => "rails/health#show", as: :rails_health_check

  root "users#new"
  resources :users, only: %i[ new create edit update ]
end
