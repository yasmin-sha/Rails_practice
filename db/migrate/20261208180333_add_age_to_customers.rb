class AddAgeToCustomers < ActiveRecord::Migration[7.1]
  def change
    add_column :customers, :age, :integer
  end
end
