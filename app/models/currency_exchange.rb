class CurrencyExchange < ApplicationRecord
  belongs_to :user
  belongs_to :from_currency, class_name: "Currency"
  belongs_to :to_currency, class_name: "Currency"

  enum :status, {
    PENDING: "PENDING",
    COMPLETED: "COMPLETED",
    REJECTED: "REJECTED"
  }

  validates :amount_from,
    presence: true,
    numericality: { greater_than: 0 }

  validates :amount_to,
    presence: true,
    numericality: { greater_than: 0 }

  validates :exchange_rate,
    presence: true,
    numericality: { greater_than: 0 }

  validates :status,
    presence: true,
    inclusion: { in: statuses.keys }
    
end
