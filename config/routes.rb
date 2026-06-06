Rails.application.routes.draw do
  devise_for :users

  resources :tweets
  resources :homes
  resources :specials
  root 'homes#top'


end
