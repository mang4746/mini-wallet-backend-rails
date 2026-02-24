class Auth::SessionsController < ApplicationController
  skip_before_action :authorize_request, only: :create
  
  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)

      render json: {
        message: "Login correcto",
        token: token
      }, status: :ok
    else
      render json: { error: "Email o Contraseña invalidos" }, status: :unauthorized
    end
  end
end
