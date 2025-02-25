class RemoveUserIdColumnFromEmployees < ActiveRecord::Migration[8.0]
  def change
    remove_column :employees, :user_id
  end
end
