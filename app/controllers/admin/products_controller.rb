class Admin::ProductsController < ApplicationController
  before_action :require_admin
  before_action :set_product, only: [:show, :edit, :update, :destroy]
  
  def index
    @products = Product.all.order(:title)
  end
  
  def show
  end
  
  def new
    @product = Product.new
  end
  
  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to admin_products_path, notice: 'Product created successfully!'
    else
      render :new
    end
  end
  
  def edit
  end
  
  def update
    if @product.update(product_params)
      redirect_to admin_products_path, notice: 'Product updated successfully!'
    else
      render :edit
    end
  end
  
  def destroy
    @product.destroy
    redirect_to admin_products_path, notice: 'Product deleted successfully!'
  end
  
  private
  
  def set_product
    @product = Product.find(params[:id])
  end
  
  def product_params
    params.require(:product).permit(:title, :price, :platform, :condition, :stock, :description, :category, :image_url)
  end
end