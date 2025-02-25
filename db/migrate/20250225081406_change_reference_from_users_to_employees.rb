class ChangeReferenceFromUsersToEmployees < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :integration_users, :users
    add_reference :integration_users, :employee, foreign_key: true
  end
end
