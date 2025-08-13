class OrdersController < ApplicationController
  before_action :require_user
  
  def new
    redirect_to cart_path if cart_items.empty?
    @customer = Customer.new
    @cart_items = cart_items
    @cart_total = cart_total
  end
  
  def create
    @customer = Customer.find_or_create_by(email: customer_params[:email]) do |customer|
      customer.assign_attributes(customer_params)
    end
    
    if @customer.persisted? || @customer.save
      @order = Order.new(
        user: @current_user,
        customer: @customer,
        status: 'Pending',
        pst: 0,
        gst: 0,
        hst: 0
      )
      
      @order.calculate_taxes(@customer.province)
      
      if @order.save
        create_order_items
        session[:cart] = {}
        redirect_to order_path(@order), notice: 'Order placed successfully!'
      else
        @cart_items = cart_items
        @cart_total = cart_total
        render :new
      end
    else
      @cart_items = cart_items
      @cart_total = cart_total
      render :new
    end
  end
  
  def show
    @order = Order.find(params[:id])
  end
  
  private
  
  def require_user
    redirect_to new_session_path unless @current_user
  end
  
  def customer_params
    params.require(:customer).permit(:first_name, :last_name, :email, :address, :city, :province, :postal_code)
  end
  
  def create_order_items
    cart_items.each do |item|
      OrderItem.create!(
        order: @order,
        product: item[:product],
        quantity: item[:quantity],
        price_at_purchase: item[:product].price
      )
    end
  end
end