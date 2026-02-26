module Auth
  class MeController < ApplicationController
    def show
      response = HttpResponse.success(
        message: "Usuario autenticado",
        status: :ok,
        data: {
          user: current_user_payload
        }
      )
  
      render_response(response, :ok)
    end
  
    private
  
    def current_user_payload
      @current_user.slice(
        :id,
        :email,
        :username,
        :first_name,
        :last_name,
        :birth_date,
        :status,
        :created_at
      )
    end
  end
end 
