class Auth::SessionsController < ApplicationController
  skip_before_action :authorize_request, only: :create
  
  def create
  end
end
