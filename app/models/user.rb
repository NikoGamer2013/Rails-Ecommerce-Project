class User < ApplicationRecord
  has_secure_password
  
  has_many :orders, dependent: :destroy
  
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 20 }
  validates :password, length: { minimum: 6 }, allow_nil: true
end