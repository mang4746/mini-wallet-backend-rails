require 'rails_helper'

RSpec.describe "Exchange::Exchanges", type: :request do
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

  let!(:usd) do
    Currency.create!(
      code: "USD",
      name: "Dollar",
      currency_type: "FIAT",
      precision: 2
    )
  end

  let!(:btc) do
    Currency.create!(
      code: "BTC",
      name: "Bitcoin",
      currency_type: "CRYPTO",
      precision: 8
    )
  end

  let!(:usd_wallet) do
    Wallet.create!(user: user, currency: usd, balance: 100)
  end

  let!(:btc_wallet) do
    Wallet.create!(user: user, currency: btc, balance: 0)
  end

  before do
    allow(Pricing::PriceProvider)
      .to receive(:fetch_rate)
      .and_return(BigDecimal("0.5"))
  end

  describe "POST /exchange/exchanges" do
    it "creates exchange in pending state" do
      post "/exchange/exchanges",
           params: {
             exchange: {
               from_wallet_id: usd_wallet.id,
               to_wallet_id: btc_wallet.id,
               amount: 10
             }
           },
           headers: auth_headers(user)

      expect(response).to have_http_status(:created)

      exchange = CurrencyExchange.last
      expect(exchange.status).to eq("pending")
      expect(exchange.amount_from).to eq(BigDecimal("10"))
    end

    it "returns error if insufficient balance" do
      post "/exchange/exchanges",
           params: {
             exchange: {
               from_wallet_id: usd_wallet.id,
               to_wallet_id: btc_wallet.id,
               amount: 1000
             }
           },
           headers: auth_headers(user)

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "PATCH /exchange/exchanges/:id/confirm" do
    let!(:exchange) do
      CurrencyExchange.create!(
        user: user,
        from_wallet: usd_wallet,
        to_wallet: btc_wallet,
        amount_from: 10,
        amount_to: 5,
        rate: 0.5,
        status: :pending
      )
    end

    it "confirms exchange and updates balances" do
      patch "/exchange/exchanges/#{exchange.id}/confirm",
            headers: auth_headers(user)

      expect(response).to have_http_status(:ok)

      exchange.reload
      usd_wallet.reload
      btc_wallet.reload

      expect(exchange.status).to eq("completed")
      expect(usd_wallet.balance).to eq(BigDecimal("90"))
      expect(btc_wallet.balance).to eq(BigDecimal("5"))
    end
  end

  describe "PATCH /exchange/exchanges/:id/reject" do
    let!(:exchange) do
      CurrencyExchange.create!(
        user: user,
        from_wallet: usd_wallet,
        to_wallet: btc_wallet,
        amount_from: 10,
        amount_to: 5,
        rate: 0.5,
        status: :pending
      )
    end

    it "rejects exchange" do
      patch "/exchange/exchanges/#{exchange.id}/reject",
            headers: auth_headers(user)

      expect(response).to have_http_status(:ok)

      exchange.reload
      expect(exchange.status).to eq("rejected")
    end
  end
end