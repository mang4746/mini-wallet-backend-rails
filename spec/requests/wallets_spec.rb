def create_user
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

RSpec.describe "Wallets", type: :request do
  let!(:user) { create_user }
  let!(:currency) do
    Currency.create!(
      code: "USD",
      name: "Dollar",
      currency_type: "FIAT",
      precision: 2
    )
  end

  let!(:wallet) do
    Wallet.create!(
      user: user,
      currency: currency,
      balance: 100
    )
  end

  describe "GET /wallets" do
    it "returns wallets for authenticated user" do
      get "/wallets", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["data"].length).to eq(1)
    end
  end
end