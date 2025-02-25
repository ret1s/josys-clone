class RemoveMatchingUserIdColumnFromIntegrationUsers < ActiveRecord::Migration[8.0]
  def change
    remove_column :integration_users, :matching_user_id, :integer
  end
end
