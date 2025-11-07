class AddFieldsToProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :expiry_date, :date
    add_column :products, :product_type, :integer
  end
end
