Rails.application.routes.draw do
  # Page d'accueil
  root 'gossips#index'

  # Cette ligne crée automatiquement les 7 routes standard (new, create, show, etc.)
  resources :gossips
  
  # Pages statiques et profil utilisateur (affichage du profil)
  get '/team', to: 'static_pages#team'
  get '/contact', to: 'static_pages#contact'
  get '/welcome/:first_name', to: 'static_pages#welcome'
  resources :users, only: [:show]
end
