class FixManagerForeignKeyOnEmployees < ActiveRecord::Migration[7.1]
  def change
    remove_foreign_key :employees, column: :manager_id

    add_foreign_key :employees, :employees, column: :manager_id
  end
end