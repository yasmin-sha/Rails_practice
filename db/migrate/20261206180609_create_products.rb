class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string :name
      t.decimal :price
      add_index :products, [:name, :category], unique: true

      t.timestamps
    end
  end
end
