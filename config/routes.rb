Rails.application.routes.draw do
  # ActiveAdmin (admin login at /admin)
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  # Customer accounts
  devise_for :customers

  root "products#index"

  resources :products, only: %i[index show]
  resources :categories, only: :show
  resource :cart, only: :show
  resources :cart_items, only: %i[create update destroy], param: :product_id
  resource :checkout, only: %i[new create]
  resources :orders, only: %i[index show]
  get "pages/:slug", to: "site_pages#show", as: :page

  get "up" => "rails/health#show", as: :rails_health_check
end
