require Rails.root.join("app/constraints/logged_in_constraint")

Rails.application.routes.draw do
  # Articles
  resources :articles, only: [:index, :show] do
    member do
      patch :publish
      patch :unpublish
    end
  end

  
  # Comments (only allowed if logged in via constraint)
  constraints LoggedInConstraint.new do
    post 'articles/:article_id/comments', to: 'comments#create', as: 'article_comments'
  end

  # Users (just index & show for browsing user data)
  # resources :users, only: [:index, :show]
  resources :users, only: [:new, :create]

  # Session login/logout routes
  get    'login',  to: 'sessions#new'
  post   'login',  to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # Root path (optional: redirect to article list)
  root to: 'articles#index'
end

