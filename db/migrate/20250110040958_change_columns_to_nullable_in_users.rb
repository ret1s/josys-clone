class ChangeColumnsToNullableInUsers < ActiveRecord::Migration[8.0]
  def change
    change_column_null :users, :name, true
    change_column_null :users, :status, true
    change_column_null :users, :devices, true
    change_column_null :users, :role, true
  end
end
