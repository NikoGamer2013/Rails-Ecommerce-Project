class AdminController < ApplicationController
  before_action :require_admin
  
  def dashboard
    @products_count = Product.count
    @orders_count = Order.count
    @recent_orders = Order.order(created_at: :desc).limit(5)
  end
end