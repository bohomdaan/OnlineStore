Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  devise_for :users
  get "feedback/new"
  get "feedback/create"
  # 1. Головна сторінка (http://localhost:3000)
  root "pages#home"

  # 2. Сторінка "Про нас" (http://localhost:3000/about)
  get "about", to: "pages#about"

  # 3. Маршрути товарів (з попередньої лаби)
  resources :products do
     resources :comments
  end

  # 4. Маршрути для зворотного зв'язку
  get "feedback", to: "feedback#new", as: "feedback"
  post "feedback", to: "feedback#create", as: "create_feedback"
  # API маршрути
namespace :api do
  namespace :v1 do
    resources :products, only: [:index, :show]
  end
end
end
