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

  # Área de administración
  namespace :admin do
    # Login exclusivo para administradores
    get 'login', to: 'sessions#new', as: 'login'
    post 'login', to: 'sessions#create'
    delete 'logout', to: 'sessions#destroy', as: 'logout'

    # Dashboard principal
    get '/', to: 'dashboard#index', as: 'dashboard'
  end
end
