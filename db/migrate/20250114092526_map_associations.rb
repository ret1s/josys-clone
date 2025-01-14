class MapAssociations < ActiveRecord::Migration[8.0]
  def change
    add_reference :integration_users, :integrations, null: false, foreign_key: true
  end
end
