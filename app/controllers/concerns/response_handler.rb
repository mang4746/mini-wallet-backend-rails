module ResponseHandler
  extend ActiveSupport::Concern

  def render_response(response, status)
    render json: response, status: status
  end
end