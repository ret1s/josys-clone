class AddIntegrationIdInIntegrationUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :integration_users, :integration_id, :integer
  end
end
