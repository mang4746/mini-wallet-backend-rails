require 'rails_helper'

RSpec.describe "Auth::Mes", type: :request do
  describe "GET /show" do
    it "returns http success" do
      get "/auth/me/show"
      expect(response).to have_http_status(:success)
    end
  end

end
