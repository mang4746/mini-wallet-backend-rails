class ApplicationController < ActionController::API
  
  include AuthorizationHandler
  include ResponseHandler
  include PaginationHandler
end
