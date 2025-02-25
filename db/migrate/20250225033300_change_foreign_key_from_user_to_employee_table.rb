class ChangeForeignKeyFromUserToEmployeeTable < ActiveRecord::Migration[8.0]
  def change
    remove_reference :users, :employee, foreign_key: true
    remove_column :users, :employee_id, :integer
    add_reference :employees, :user, foreign_key: true
  end
end
