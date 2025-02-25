class AddMatchingUserIdToIntegrationUserTable < ActiveRecord::Migration[8.0]
  def change
    add_column :integration_users, :matching_user_id, :integer
    add_foreign_key :integration_users, :users, column: :matching_user_id
    add_index :integration_users, :matching_user_id
  end
end
