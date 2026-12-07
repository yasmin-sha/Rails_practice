class AllowNullManagerIdOnEmployees < ActiveRecord::Migration[7.1]
  def change
    change_column_null :employees, :manager_id, true
  end
end
