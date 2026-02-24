class User < ApplicationRecord
  has_secure_password

  enum :status, { active: 0, suspended: 1, blocked: 2 }

  validates :email, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true
end
