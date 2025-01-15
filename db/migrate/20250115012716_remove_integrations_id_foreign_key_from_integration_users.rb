class RemoveIntegrationsIdForeignKeyFromIntegrationUsers < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :integration_users, :integrations
    remove_reference :integration_users, :integrations, index: true
  end
end
