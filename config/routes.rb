Rails.application.routes.draw do
  devise_for :users

  resources :tweets
  resources :specials
  root 'tweets#index'


end
