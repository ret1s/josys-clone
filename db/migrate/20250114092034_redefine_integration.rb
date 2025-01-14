class RedefineIntegration < ActiveRecord::Migration[8.0]
  def change
    rename_column :integrations, :app_catalog_id, :app_id
    add_column :integrations, :provisioner_id, :integer
    add_column :integrations, :last_refresh_at, :datetime
    add_column :integrations, :credentials, :json
  end
end
