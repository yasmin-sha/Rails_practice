class RemoveAdressFromCustomer < ActiveRecord::Migration[7.1]
  def change
    remove_column :customers, :address, :string
  end
end
