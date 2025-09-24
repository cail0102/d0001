# app/controllers/admin/sessions_controller.rb
module Admin
  class SessionsController < ApplicationController
    def new
      # Muestra el formulario de login
    end

def create
  user = User.find_by(email: params[:email])
  if user&.authenticate(params[:password]) && user.admin?
    session[:user_id] = user.id
    redirect_to admin_dashboard_path
  else
    flash.now[:alert] = "Credenciales inválidas o no eres administrador"
    render :new
  end
end

    def destroy
      session[:user_id] = nil
      redirect_to admin_login_path, notice: "Sesión cerrada"
    end
  end
end
