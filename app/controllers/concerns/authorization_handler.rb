module AuthorizationHandler
  extend ActiveSupport::Concern

  included do
    before_action :authorize_request
  end

  private

  def current_user
    @current_user
  end

  def authorize_request
    header = request.headers['Authorization']
    return render_unauthorized unless header&.start_with?("Bearer ")

    token = header.split(' ').last

    begin
      decoded = JsonWebToken.decode(token)
      @current_user = User.find(decoded[:user_id])
    rescue JWT::ExpiredSignature
      render_unauthorized
    rescue JWT::DecodeError
      render_unauthorized
    rescue ActiveRecord::RecordNotFound
      render_unauthorized
    end
  end

  #def authorize_request
  #  header = request.headers['Authorization']
  #  return render_unauthorized unless header
  #
  #  token = header.split(' ').last
  #  decoded = JsonWebToken.decode(token)
  #  return render_unauthorized unless decoded
  #
  #  @current_user = User.find_by(id: decoded[:user_id])
  #  return render_unauthorized unless @current_user
  #end

  def render_unauthorized
    response = HttpResponse.error(
      message: 'Unauthorized',
      status: :unauthorized
    )
    render_response(response, :unauthorized)
  end
end