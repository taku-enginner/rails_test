Rails.application.routes.draw do
  get "comments/index"
  get "comments/show"
  post "comments/create"
  post "comments/update"
  post "comments/destroy"
  get "users/index"
  post "users/create"
  post "users/destroy"
  get "tasks/index"
  get "tasks/show"
  post "tasks/create"
  post "tasks/update"
  post "tasks/destroy"


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
