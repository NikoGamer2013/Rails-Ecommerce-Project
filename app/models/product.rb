class Product < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items
  
  validates :title, presence: true, length: { minimum: 2, maximum: 100 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :platform, presence: true
  validates :condition, presence: true, inclusion: { in: %w[New Used] }
  validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :category, presence: true
  
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search_by_keyword, ->(keyword) { where("title ILIKE ? OR description ILIKE ?", "%#{keyword}%", "%#{keyword}%") if keyword.present? }
  scope :available, -> { where('stock > 0') }
  
  CATEGORIES = ['Action', 'Adventure', 'RPG', 'Sports', 'Racing', 'Puzzle', 'Console', 'Accessories'].freeze
  PLATFORMS = ['PS5', 'PS4', 'Xbox Series X/S', 'Xbox One', 'Nintendo Switch', 'PC', 'Multi-Platform'].freeze
end