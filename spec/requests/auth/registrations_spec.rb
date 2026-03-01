require 'rails_helper'

RSpec.describe "Auth::Registrations", type: :request do
  describe "POST /auth/register" do
    let(:valid_params) do
      {
        email: "test@example.com",
        username: "testuser",
        password: "password123",
        password_confirmation: "password123",
        first_name: "Test",
        last_name: "User",
        birth_date: "1990-01-01"
      }
    end

    it "creates a new user and returns token" do
      post "/auth/register", params: valid_params

      expect(response).to have_http_status(:created)

      json = JSON.parse(response.body)
      expect(json["data"]["token"]).to be_present
    end

    it "returns error if validation fails" do
      post "/auth/register", params: valid_params.merge(email: "")

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end