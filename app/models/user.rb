class User < ApplicationRecord
  has_secure_password

  enum :status, { active: 0, suspended: 1, blocked: 2 }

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
end
