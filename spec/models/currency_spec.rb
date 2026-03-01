require 'rails_helper'

RSpec.describe Currency, type: :model do
  subject {
    described_class.new(
      code: "USDT",
      name: "Tether",
      currency_type: "CRYPTO",
      precision: 6
    )
  }

  describe "validations" do
    it "es válido con atributos correctos" do
      expect(subject).to be_valid
    end

    it "es inválido sin code" do
      subject.code = nil
      expect(subject).not_to be_valid
    end

    it "no permite code duplicado" do
      subject.save!
      duplicate = subject.dup
      expect(duplicate).not_to be_valid
    end

    it "es inválido con currency_type incorrecto" do
      expect {
        subject.currency_type = "INVALID"
      }.to raise_error(ArgumentError)
    end

    it "requiere precision entera >= 0" do
      subject.precision = -1
      expect(subject).not_to be_valid
    end
  end

  describe "enums" do
    it "define FIAT y CRYPTO" do
      expect(Currency.currency_types.keys).to include("FIAT", "CRYPTO")
    end
  end
end