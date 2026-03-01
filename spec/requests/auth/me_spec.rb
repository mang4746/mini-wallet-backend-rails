require 'rails_helper'

RSpec.describe "Auth::Me", type: :request do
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

  describe "GET /auth/me" do
    it "returns current user if authorized" do
      get "/auth/me", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["data"]["email"]).to eq(user.email)
    end

    it "returns unauthorized without token" do
      get "/auth/me"

      expect(response).to have_http_status(:unauthorized)
    end
  end
end