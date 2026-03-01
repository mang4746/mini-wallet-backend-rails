require 'rails_helper'

RSpec.describe User, type: :model do
  subject {
    described_class.new(
      email: "miguel@example.com",
      password: "123456",
      first_name: "Miguel",
      last_name: "Soto",
      birth_date: Date.new(2000, 1, 1)
    )
  }

  describe "validations" do
    it "es válido con datos correctos" do
      expect(subject).to be_valid
    end

    it "requiere email" do
      subject.email = nil
      expect(subject).not_to be_valid
    end

    it "requiere first_name" do
      subject.first_name = nil
      expect(subject).not_to be_valid
    end

    it "requiere last_name" do
      subject.last_name = nil
      expect(subject).not_to be_valid
    end
  end

  describe "username generation" do
    it "genera username automáticamente si no se proporciona" do
      subject.username = nil
      subject.save!
      expect(subject.username).to eq("miguel")
    end

    it "genera username incremental correctamente cuando la base se repite" do
      user1 = User.create!(
        email: "miguel@test.com",
        password: "123456",
        first_name: "Miguel",
        last_name: "Soto",
        birth_date: Date.new(2000, 1, 1)
      )

      user2 = User.create!(
        email: "miguel@otro.com",   # 👈 misma base
        password: "123456",
        first_name: "Miguel",
        last_name: "Soto",
        birth_date: Date.new(2000, 1, 1)
      )

      expect(user1.username).to eq("miguel")
      expect(user2.username).to eq("miguel1")
    end
  end

  describe "enum status" do
    it "define active, suspended y blocked" do
      expect(User.statuses.keys).to include("active", "suspended", "blocked")
    end
  end
end