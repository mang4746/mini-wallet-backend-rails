Rails.application.routes.draw do

  # Auth
  namespace :auth do
    post :register, to: "registrations#create"
    post :login, to: "sessions#create"
    get :me, to: "me#show"
  end

  # Health
  get "health", to: "health#index"
  
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # Currencies
  resources :currencies, only: [:index, :show]

  # Wallets
  resources :wallets, only: [:index, :show]

  # Exchanges
  namespace :exchange do
    resources :exchanges, only: [:index, :create] do
      member do
        patch :confirm
        patch :reject
      end
    end
  end

  # namespace :exchange do
  #   resources :exchanges, only: [:create]
  #   patch "exchanges/:id/confirm", to: "exchanges#confirm"
  #   patch "exchanges/:id/reject", to: "exchanges#reject"
  # end

  # API Documentación
  if Rails.env.development?
    mount Rswag::Ui::Engine => '/api-docs'
    mount Rswag::Api::Engine => '/api-docs'
  end
end
