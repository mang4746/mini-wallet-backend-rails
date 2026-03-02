class HealthController < ApplicationController
  skip_before_action :authorize_request

  def index
    response = HttpResponse.success(
        message: "Mini Wallet API v0.7 disponible y funcionando",
        status: :ok,
      )
    render_response(response, :ok)
  end
end