Rails.application.routes.draw do
  get "maps/index"
  # Devise routes for users (Login, Sign Up, etc.)
  devise_for :users

  # ★トップページを「ツイート一覧」から「マップ一覧」に変更
  root to: 'maps#index'

  # ★マップ一覧用のルートを追加
  get 'maps/index'
  resources :maps, only: [:index]

  # Nested routes to enable BOTH Likes and Comments under each tweet
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end

  # Added: Route pattern for the User profile / My Page interface
  resources :users, only: [:show]
end