# app/controllers/admin/dashboard_controller.rb
module Admin
  class DashboardController < ApplicationController
    before_action :require_admin

    def index
      @users = User.all
    end

    private

private

def require_admin
  unless current_user&.admin?
    redirect_to admin_login_path, alert: "Acceso restringido"
  end
end

  end
end

