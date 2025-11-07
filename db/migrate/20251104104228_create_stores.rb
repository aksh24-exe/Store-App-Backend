class CreateStores < ActiveRecord::Migration[7.2]
  def change
    create_table :stores do |t|
      t.string :store_name
      t.text :store_description

      t.timestamps
    end
  end
end
