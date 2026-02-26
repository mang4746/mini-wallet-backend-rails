require 'rails_helper'

RSpec.describe "Exchange::Exchanges", type: :request do
  describe "GET /show" do
    it "returns http success" do
      get "/exchange/exchanges/show"
      expect(response).to have_http_status(:success)
    end
  end

end
