class ApplicationController < ActionController::API
  
  include ResponseHandler
  include AuthorizationHandler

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
