class AddCompositeIndexToProducts < ActiveRecord::Migration[7.1]
  def change
    add_index :products, [:category, :price]
  end
end
