class RemoveForeignKeyFromEmployeeToUser < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :employees, :users
  end
end
