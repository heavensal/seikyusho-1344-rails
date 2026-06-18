Rails.application.routes.draw do
  namespace :auth do
    resource :session, only: %i[ new create destroy ]
    resources :passwords, param: :token, only: %i[ new edit update ]
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#show"

  resources :clients
  resources :projects
  resources :services
  resources :invoices do
    member do
      post :duplicate
      patch :mark_paid
      patch :mark_unpaid
      post :generate_pdf
      get :download_pdf
    end
  end
end
