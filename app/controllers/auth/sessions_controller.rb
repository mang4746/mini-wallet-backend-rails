class Auth::SessionsController < ApplicationController
  skip_before_action :authorize_request, only: :create
  
  def create
    # userDb = User.find_by(email: params[:email])
    
    user = params[:user]
    userDb = User.find_by(email: user) || User.find_by(username: user)

    if userDb&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: userDb.id)

      response = HttpResponse.success(
        message: "Login correcto",
        status: :ok,
        data: {
          token: token,
        }
      )
      render_response(response, :ok)
    else
      response = HttpResponse.error(
        message: "Email o Contraseña invalidos",
        errors: nil,
        status: :unauthorized
      )
      render_response(response, :unauthorized)
    end
  end
end
