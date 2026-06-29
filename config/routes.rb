Rails.application.routes.draw do
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  root "rooms#index"

  get "users/account", to: "users#account"

  namespace :users do
    resource :profile, only: [:show, :edit, :update]
  end

  resources :rooms do
    collection do
      get :own
      get :search   # 検索結果ページ
    end
  end

  resources :reservations, only: [:index, :create, :destroy] do
    collection do
      post :confirm   # 予約確認ページ
    end
  end
end