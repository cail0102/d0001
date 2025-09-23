Rails.application.routes.draw do
  # Página principal
  root 'pages#homepage'

  # Registro de usuarios
  get 'signup', to: 'users#new', as: 'signup'
  post 'users', to: 'users#create'

  # Inicio de sesión
  get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'

  # Cierre de sesión
  delete 'logout', to: 'sessions#destroy', as: 'logout'

  # Opcional: perfil de usuario
  get 'profile', to: 'users#show', as: 'profile'

  # Puedes agregar otras rutas aquí
end