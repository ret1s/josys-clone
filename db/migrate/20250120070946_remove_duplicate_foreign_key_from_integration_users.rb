class RemoveDuplicateForeignKeyFromIntegrationUsers < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :integration_users, column: :integration_id if foreign_key_exists?(:integration_users, column: :integration_id)
  end
end
