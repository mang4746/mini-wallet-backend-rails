require 'rails_helper'

RSpec.describe CurrencyExchange, type: :model do
  let(:user) {
    User.create!(
      email: "exchange@example.com",
      password: "123456",
      first_name: "Ex",
      last_name: "Change",
      birth_date: Date.new(2000, 1, 1)
    )
  }

  let(:currency1) {
    Currency.create!(
      code: "USDT",
      name: "Tether",
      currency_type: "CRYPTO",
      precision: 6
    )
  }

  let(:currency2) {
    Currency.create!(
      code: "CLP",
      name: "Peso Chileno",
      currency_type: "FIAT",
      precision: 0
    )
  }

  let(:wallet_from) {
    Wallet.create!(user: user, currency: currency1, balance: 1000)
  }

  let(:wallet_to) {
    Wallet.create!(user: user, currency: currency2, balance: 0)
  }

  subject {
    described_class.new(
      user: user,
      from_wallet: wallet_from,
      to_wallet: wallet_to,
      amount_from: 100,
      amount_to: 95000,
      rate: 950
    )
  }

  describe "validations" do
    it "es válido con datos correctos" do
      expect(subject).to be_valid
    end

    it "requiere amount_from > 0" do
      subject.amount_from = 0
      expect(subject).not_to be_valid
    end

    it "requiere rate > 0" do
      subject.rate = -1
      expect(subject).not_to be_valid
    end
  end

  describe "enum status" do
    it "define pending, completed y rejected" do
      expect(CurrencyExchange.statuses.keys).to include("pending", "completed", "rejected")
    end
  end
end