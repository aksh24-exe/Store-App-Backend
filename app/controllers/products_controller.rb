class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show edit update destroy ]
  def index
    begin
      products = Product.all
      render json: { products: products, msg: "All the Products" }, status: :ok
    rescue => e
      render json: { error: e.message, msg: "Products not found" }, status: :not_found
    end
  end

  def show
    begin
      render json: { product: @product, msg: "Product" }, status: :ok
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Product not found" }, status: :not_found
    end
  end

  # def new
  #   @product = Product.new
  #   render json: @product, status: :ok
  # end

  def create
    @product = Product.new(product_params)
    puts @product
    if @product.save
    render json: { product: @product, msg: "Product created successfully" }, status: :ok
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # def edit
  # end

  def update
    if @product.update(product_params)
      render json: { product: @product, msg: "Product data is update" }, status: :ok
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    render json: { msg: "Product deleted successfully" }, status: :ok
  end

  private
  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
  params.permit(:name, :price, :store_id, :expiry_date, :product_type)
  end
end
