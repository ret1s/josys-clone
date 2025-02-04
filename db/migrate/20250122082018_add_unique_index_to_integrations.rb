class AddUniqueIndexToIntegrations < ActiveRecord::Migration[8.0]
  def change
    add_index :integrations, [ :app_id, :provisioner_id, :workspace_id ], unique: true, name: 'index_integrations_on_app_provisioner_workspace'
    end
end
