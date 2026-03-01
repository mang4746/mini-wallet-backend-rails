require 'rails_helper'

RSpec.describe "Currencies", type: :request do
  let!(:user) do
    User.create!(
      email: "test@example.com",
      username: "testuser",
      password: "password123",
      password_confirmation: "password123",
      first_name: "Test",
      last_name: "User",
      birth_date: "1990-01-01"
    )
  end

  let!(:currency) do
    Currency.create!(
      code: "USD",
      name: "Dollar",
      currency_type: "FIAT",
      precision: 2
    )
  end

  describe "GET /currencies" do
    it "returns currencies" do
      get "/currencies", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["data"].first["code"]).to eq("USD")
    end
  end
end