Rails.application.routes.draw do
  get "pages/terms"
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  root "memos#index"
  resources :memos
  get "terms", to: "pages#terms"

end
