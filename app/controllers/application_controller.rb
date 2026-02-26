class ApplicationController < ActionController::API
  
  include ResponseHandler
  include AuthorizationHandler

end
