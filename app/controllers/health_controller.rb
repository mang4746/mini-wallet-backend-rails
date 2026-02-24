class HealthController < ApplicationController
  def index
    render json: {
      status: "ok",
      message: "MiniWallet API en ejecución"
    }
  end
end
