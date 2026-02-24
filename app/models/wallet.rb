class Wallet < ApplicationRecord
  belongs_to :user
  belongs_to :currency

  validates :balance,
    presence: true,
    numericality: { greater_than_or_equal_to: 0 }

  validates :currency_id,
    uniqueness: { scope: :user_id }
    
end
