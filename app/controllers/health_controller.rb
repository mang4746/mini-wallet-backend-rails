class HealthController < ApplicationController
  def index
    response = HttpResponse.success(
        message: "MiniWallet API en ejecución",
        status: :ok,
      )
    render_response(response, :ok)
  end
end
