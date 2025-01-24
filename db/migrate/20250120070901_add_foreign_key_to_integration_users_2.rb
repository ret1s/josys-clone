class AddForeignKeyToIntegrationUsers2 < ActiveRecord::Migration[8.0]
  def change
    add_foreign_key :integration_users, :integrations, columns: :integration_id, primary_key: :id
  end
end
