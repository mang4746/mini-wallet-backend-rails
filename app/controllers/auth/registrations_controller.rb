class Auth::RegistrationsController < ApplicationController
  skip_before_action :authorize_request, only: :create
  
  def create
    user = User.new(user_params)

    if user.save
      token = JsonWebToken.encode(user_id: user.id)

      response = HttpResponse.success(
        message: "Usuario creado correctamente",
        status: :created,
        data: {
          token: token,
          # user: user.slice(:id, :email, :username, :first_name, :last_name)
        }
      )
      render_response(response, :created)
    else
      response = HttpResponse.error(
        message: "Error de validación",
        errors: user.errors.full_messages,
        status: :unprocessable_entity
      )
      render_response(response, :unprocessable_entity)
    end
  end

  private

  def user_params
    params.permit(
      :email,
      :username,
      :password,
      :password_confirmation,
      :first_name,
      :last_name,
      :birth_date,
      :currency_id
    )
  end
end
