class ApplicationController < ActionController::API
  before_action :authorize_request

  private

  def authorize_request
    header = request.headers['Authorization']
    return render_unauthorized unless header

    token = header.split(' ').last
    decoded = JsonWebToken.decode(token)
    return render_unauthorized unless decoded

    @current_user = User.find_by(id: decoded[:user_id])
    return render_unauthorized unless @current_user
  end

  def render_unauthorized
    render json: { error: 'Unauthorized' }, status: :unauthorized
  end

  #def authorize_request
  #  header = request.headers['Authorization']
  #  token = header.split(' ').last if header
  #  decoded = JsonWebToken.decode(token)
  #
  #  @current_user = User.find(decoded[:user_id]) if decoded
  #rescue
  #  render json: { error: 'Unauthorized' }, status: :unauthorized
  #end

end
