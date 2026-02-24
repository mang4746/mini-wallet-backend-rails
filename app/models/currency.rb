class Currency < ApplicationRecord
  has_many :wallets

  has_many :from_transactions,
           class_name: "Transaction",
           foreign_key: :from_currency_id

  has_many :to_transactions,
           class_name: "Transaction",
           foreign_key: :to_currency_id

  enum :currency_type, {
    FIAT: "FIAT",
    CRYPTO: "CRYPTO"
  }

  validates :code,
    presence: true,
    uniqueness: true,
    length: { maximum: 10 }

  validates :name,
    presence: true,
    length: { maximum: 50 }

  validates :currency_type,
    presence: true,
    inclusion: { in: currency_types.keys }

  validates :precision,
    presence: true,
    numericality: { only_integer: true, greater_than_or_equal_to: 0 }
    
end
