class AddAddressToStores < ActiveRecord::Migration[7.2]
  def change
    add_column :stores, :address, :json
  end
end
