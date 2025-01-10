class CreateAppCatalogs < ActiveRecord::Migration[8.0]
  def change
    create_table :app_catalogs do |t|
      t.string :name, null: false
      t.string :integration_type, null: false

      t.timestamps
    end
  end
end
