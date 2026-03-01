require 'rails_helper'

RSpec.describe "Auth::Sessions", type: :request do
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

  describe "POST /auth/login" do
    it "logs in successfully" do
      post "/auth/login", params: { user: user.email, password: "password123" }

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["data"]["token"]).to be_present
    end

    it "returns unauthorized with wrong password" do
      post "/auth/login", params: { user: user.email, password: "wrong" }

      expect(response).to have_http_status(:unauthorized)
    end
  end
end