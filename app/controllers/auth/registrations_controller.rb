module Auth
  class RegistrationsController < ApplicationController
    skip_before_action :authorize_request, only: :create
    
    def create
      user = Users::CreateUserWithWallets.call(user_params)
  
      token = JsonWebToken.encode(user_id: user.id)
  
      response = HttpResponse.success(
        message: "Usuario creado correctamente",
        status: :created,
        data: {
          token: token
        }
      )
  
      render_response(response, :created)
  
    rescue ActiveRecord::RecordInvalid => e
      response = HttpResponse.error(
        message: "Error de validación",
        errors: e.record.errors.full_messages,
        status: :unprocessable_entity
      )
  
      render_response(response, :unprocessable_entity)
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
        :birth_date
      )
    end
  end
end 

