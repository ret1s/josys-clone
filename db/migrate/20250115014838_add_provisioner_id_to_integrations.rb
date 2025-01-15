class AddProvisionerIdToIntegrations < ActiveRecord::Migration[8.0]
  def change
    remove_column :integrations, :provisioner_id, :integer
    add_reference :integrations, :provisioner, null: false, foreign_key: { to_table: :users }
  end
end
