class AddReferenceIntegrationUsersToIntegrations < ActiveRecord::Migration[8.0]
  def change
    remove_column :integration_users, :integration_id, :integer
    add_reference :integration_users, :integration, foreign_key: true
  end
end
