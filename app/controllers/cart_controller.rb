class CartController < ApplicationController
  def show
    @cart_items = cart_items
    @cart_total = cart_total
  end
  
  def add_item
    product_id = params[:product_id]
    quantity = params[:quantity].to_i || 1
    
    if session[:cart][product_id]
      session[:cart][product_id] += quantity
    else
      session[:cart][product_id] = quantity
    end
    
    redirect_to cart_path, notice: 'Item added to cart!'
  end
  
  def update_item
    product_id = params[:product_id]
    quantity = params[:quantity].to_i
    
    if quantity > 0
      session[:cart][product_id] = quantity
    else
      session[:cart].delete(product_id)
    end
    
    redirect_to cart_path
  end
  
  def remove_item
    session[:cart].delete(params[:product_id])
    redirect_to cart_path, notice: 'Item removed from cart!'
  end
  
  def clear
    session[:cart] = {}
    redirect_to cart_path, notice: 'Cart cleared!'
  end
end