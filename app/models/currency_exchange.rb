class CurrencyExchange < ApplicationRecord
  
  # Fuerza que Rails use BigDecimal y no Float
  attribute :amount_from, :decimal
  attribute :amount_to,   :decimal
  attribute :rate,        :decimal

  belongs_to :user
  belongs_to :from_wallet, class_name: "Wallet"
  belongs_to :to_wallet, class_name: "Wallet"

  enum :status, { pending: 0, completed: 1, rejected: 2 }

  validates :amount_from, 
    presence: true, 
    numericality: { greater_than: 0 }

  validates :amount_to, 
    presence: true, 
    numericality: { greater_than: 0 }

  validates :rate, 
    presence: true, 
    numericality: { greater_than: 0 }
end