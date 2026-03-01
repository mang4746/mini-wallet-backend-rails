RSpec.describe "Exchange::Exchanges", type: :request do
  let!(:user) { create_user }

  describe "GET /exchange/exchanges" do
    it "returns exchanges list" do
      get "/exchange/exchanges", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)
    end
  end
end