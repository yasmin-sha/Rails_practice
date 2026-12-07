class AddDetailsToOrders < ActiveRecord::Migration[7.1]
  def change
    add_column :orders, :product_name, :string
    add_reference :orders, :customer, null: false, foreign_key: true
  end
end
