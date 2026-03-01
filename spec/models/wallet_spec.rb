require 'rails_helper'

RSpec.describe Wallet, type: :model do
  let(:user) {
    User.create!(
      email: "test@example.com",
      password: "123456",
      first_name: "Test",
      last_name: "User",
      birth_date: Date.new(2000, 1, 1)
    )
  }

  let(:currency) {
    Currency.create!(
      code: "USDT",
      name: "Tether",
      currency_type: "CRYPTO",
      precision: 6
    )
  }

  subject {
    described_class.new(
      user: user,
      currency: currency,
      balance: 100
    )
  }

  describe "validations" do
    it "es válido con datos correctos" do
      expect(subject).to be_valid
    end

    it "no permite balance negativo" do
      subject.balance = -10
      expect(subject).not_to be_valid
    end

    it "no permite dos wallets con la misma currency para el mismo usuario" do
      subject.save!

      duplicate = described_class.new(
        user: user,
        currency: currency,
        balance: 50
      )

      expect(duplicate).not_to be_valid
    end
  end
end