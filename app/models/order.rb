class Order < ApplicationRecord
  belongs_to :user
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  
  validates :total, presence: true, numericality: { greater_than: 0 }
  validates :status, presence: true, inclusion: { in: %w[Pending Paid Shipped Delivered Cancelled] }
  validates :pst, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :gst, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :hst, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  def calculate_taxes(province)
    case province
    when 'ON'
      self.hst = (subtotal * 0.13).round(2)
      self.pst = 0
      self.gst = 0
    when 'BC'
      self.pst = (subtotal * 0.07).round(2)
      self.gst = (subtotal * 0.05).round(2)
      self.hst = 0
    when 'MB'
      self.pst = (subtotal * 0.07).round(2)
      self.gst = (subtotal * 0.05).round(2)
      self.hst = 0
    when 'AB', 'NT', 'NU', 'YT'
      self.gst = (subtotal * 0.05).round(2)
      self.pst = 0
      self.hst = 0
    else # Other provinces
      self.gst = (subtotal * 0.05).round(2)
      self.pst = 0
      self.hst = 0
    end
    
    self.total = subtotal + pst + gst + hst
  end
  
  def subtotal
    order_items.sum { |item| item.price_at_purchase * item.quantity }
  end
  
  def tax_total
    pst + gst + hst
  end
end