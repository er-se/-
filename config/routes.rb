Rails.application.routes.draw do
  get 'signup', to: 'users#new'
  post 'signup', to: 'users#create'
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  get 'schedule', to: 'schedule#index'
  get 'my_posts', to: 'posts#my_posts'
  get '/notifications', to: 'notifications#index', as: :notifications
  post '/notifications/:id/read', to: 'notifications#mark_as_read', as: :mark_notification_read

  resources :posts do
    resources :comments, only: [:create, :destroy]
    member do
      patch :toggle_status
    end
  end

  root 'posts#index'
end
