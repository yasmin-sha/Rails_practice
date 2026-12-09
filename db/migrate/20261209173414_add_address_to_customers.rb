class AddAddressToCustomers < ActiveRecord::Migration[7.1]
 
  def up
    add_column :customers, :address, :string
end

def down
  remove_column :customers, :address
end
end
