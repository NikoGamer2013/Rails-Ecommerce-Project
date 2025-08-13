class Customer < ApplicationRecord
  has_many :orders, dependent: :destroy
  
  validates :first_name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :last_name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :address, presence: true
  validates :city, presence: true
  validates :province, presence: true, inclusion: { in: %w[AB BC MB NB NL NS NT NU ON PE QC SK YT] }
  validates :postal_code, presence: true, format: { with: /\A[A-Za-z]\d[A-Za-z] \d[A-Za-z]\d\z/ }
  
  def full_name
    "#{first_name} #{last_name}"
  end
end