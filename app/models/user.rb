class User < ApplicationRecord
  before_save { self.email = email.downcase }
  validates :name, length: { in: 3..50 }, presence: true
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i
  validates :email, length: { in: 3..255 }, presence: true,
            format: { with: VALID_EMAIL_REGEX },
            uniqueness: true
  has_secure_password
  validates :password, presence: true, length: { minimum: 5 }
end
