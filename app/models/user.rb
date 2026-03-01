class User < ApplicationRecord
  has_secure_password

  # Relaciones
  has_many :wallets, dependent: :destroy
  has_many :currencies, through: :wallets
  has_many :currency_exchanges, dependent: :destroy

  # Callbacks
  before_validation :generate_username, on: :create

  # Enums
  enum :status, { active: 0, suspended: 1, blocked: 2 }

  # Validaciones
  validates :email, 
    presence: true,
    uniqueness: true,
    length: { maximum: 255 }

  validates :username, 
    presence: true, 
    uniqueness: true,
    length: { minimum: 3, maximum: 20 },
    format: { with: /\A[a-zA-Z0-9_]+\z/, message: "solo letras, números y _" }

  validates :first_name,
  presence: true,
  length: { maximum: 100 }

  validates :last_name,
    presence: true,
    length: { maximum: 100 }
  
  private
    
  # Generacion de username
  def generate_username
    return if username.present?
    return if email.blank?

    base = email.split('@').first.gsub(/[^a-zA-Z0-9_]/, '')
    candidate = base
    counter = 1

    while User.exists?(username: candidate)
      candidate = "#{base}#{counter}"
      counter += 1
    end

    self.username = candidate
  end

end
