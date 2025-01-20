class AddPublicIdToIntegration < ActiveRecord::Migration[8.0]
  def change
    add_column :integrations, :workspace_id, :string
  end
end
