class CreateIntegrations < ActiveRecord::Migration[8.0]
  def change
    create_table :integrations do |t|
      t.string :label, null: false
      t.references :app_catalog, null: false, foreign_key: true

      t.timestamps
    end
  end
end
