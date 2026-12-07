Rails.application.routes.draw do
  get 'signup', to: 'users#new'
  post 'signup', to: 'users#create'
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  root "posts#index"
  get "/posts", to: "posts#index"
  get "/posts/new", to: "posts#new", as: :new_post
  post "/posts", to: "posts#create"
  get "/posts/:id", to: "posts#show", as: :post
  get "/posts/:id/edit", to: "posts#edit", as: :edit_post
  patch "/posts/:id", to: "posts#update"
  delete "/posts/:id", to: "posts#destroy"
end
