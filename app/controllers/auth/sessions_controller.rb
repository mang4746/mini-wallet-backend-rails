module Auth
  class SessionsController < ApplicationController
    skip_before_action :authorize_request, only: :create
    
    def create
      # Validar parámetros requeridos
      unless params[:user].present? && params[:password].present?
        response = HttpResponse.error(
          message: "Usuario y contraseña son requeridos",
          errors: nil,
          status: :bad_request
        )
        return render_response(response, :bad_request)
      end
  
      # Buscar usuario
      user_param = params[:user]
      user_db = User.find_by(email: user_param) || User.find_by(username: user_param)
  
      unless user_db
        response = HttpResponse.error(
          message: "Usuario inválido",
          errors: nil,
          status: :unauthorized
        )
        return render_response(response, :unauthorized)
      end
  
      # Validar contraseña
      unless user_db.authenticate(params[:password])
        response = HttpResponse.error(
          message: "Contraseña incorrecta",
          errors: nil,
          status: :unauthorized
        )
        return render_response(response, :unauthorized)
      end
  
      # Generar token
      token = JsonWebToken.encode(user_id: user_db.id)
  
      response = HttpResponse.success(
        message: "Login correcto",
        status: :ok,
        data: {
          token: token
        }
      )
      render_response(response, :ok)
    end
    
  end
end