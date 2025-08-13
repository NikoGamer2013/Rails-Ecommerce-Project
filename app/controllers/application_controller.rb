class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  
  before_action :current_user
  before_action :initialize_cart
  
  private
  
  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end
  
  def require_admin
    redirect_to root_path unless @current_user&.username == 'admin'
  end
  
  def initialize_cart
    session[:cart] ||= {}
  end
  
  def cart_items
  @cart_items ||= session[:cart].map do |product_id, quantity|
    product = Product.find_by(id: product_id)
    next unless product
    { product: product, quantity: quantity.to_i }
  end.compact
end
  
  def cart_total
    cart_items.sum { |item| item[:product].price * item[:quantity] }
  end
  
  helper_method :current_user, :cart_items, :cart_total
end