class StoresController < ApplicationController
# skip_before_action :verify_authenticity_token

# index => Retrieve all stores along with their associated products
# Step 1: Fetch all store records (without products yet)
#          SQL => SELECT * FROM stores;
# Step 2: While rendering, we include products for each store
#          SQL => SELECT * FROM products WHERE store_id IN (all store IDs);
# Step 3: Rails merges the stores and their products,
#          then returns the final JSON response
def index
    @stores = Store.includes(:products).all
    render json: { stores: @stores.as_json(include: :products), msg: "All the Stores" }, status: :ok
end

  # show => to retrive the particular data with thier product
  def show
    begin
      @store = Store.find(params[:id])
      render json: { store: @store.as_json(include: :products), msg: "Store fetched successfully" }, status: :ok
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Store not found" }, status: :not_found
    end
  end

  # new action just shows a form : so we not to create when we used postman
  # def new
  #   @store = Store.new
  # end

  def create
    store = Store.new(store_params)

    if store.save
      render json: { msg: "Store created successfully", store: store }, status: :created
    else
      render json: { errors: store.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # edit action just shows a form to edit : so we not to create when we used postman
  # def edit
  #   @store = Store.find(params[:id])
  # end

  def update
    @store = Store.find(params[:id])
    if @store.update(store_params)
      render json: { store: @store, msg: "Store data is update" }, status: :ok
    else
      render json: { errors: store.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    begin
      store = Store.find(params[:id])
      store.destroy
      render json: { msg: "Store deleted successfully" }, status: :ok
    rescue ActiveRecord::RecordNotFound
      render json: { msg: "Store not found" }, status: :not_found
    rescue ActiveRecord::InvalidForeignKey
      render json: { msg: "Cannot delete store because of the products " }, status: :unprocessable_entity
    rescue => e
      render json: { msg: e.message }, status: :internal_server_error
    end
  end

  private

  def store_params
    params.permit(:store_name, :store_description, address: [ :state, :place, :country, :pincode ])
  end
end
