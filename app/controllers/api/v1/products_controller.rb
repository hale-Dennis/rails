class Api::V1::ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).all
    @products = @products.available if params[:status] == 'available'
    @products = @products.cheaper_than(params[:max_price]) if params[:max_price].present?

    render json: @products
  end

  def show
    @product = Product.find(params[:id])
    render json: @product
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      # Broadcast the new product to the channel
      ActionCable.server.broadcast('products_channel', ProductSerializer.new(@product).as_json)
      render json: @product, status: :created
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  def update
    @product = Product.find(params[:id])
    if @product.update(product_params)
      render json: @product
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    head :no_content
  end

  private
  def product_params
    params.require(:product).permit(:name, :description, :price, :category_id)
  end
end
