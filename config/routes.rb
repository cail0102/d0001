Rails.application.routes.draw do
  # Página principal
  root 'pages#homepage'

  # Registro de usuarios
  get '/signup', to: 'users#new', as: 'signup'
  post '/users', to: 'users#create', as: 'users'

  # Sesiones (login/logout)
  get '/login', to: 'sessions#new', as: 'login'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy', as: 'logout'
end
