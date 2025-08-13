class ProductsController < ApplicationController
  def index
    @products = Product.all
    @products = @products.by_category(params[:category]) if params[:category].present?
    @products = @products.search_by_keyword(params[:search]) if params[:search].present?
    @products = @products.available.order(:title)
    @categories = Product::CATEGORIES
  end
  
  def show
    @product = Product.find(params[:id])
  end
end