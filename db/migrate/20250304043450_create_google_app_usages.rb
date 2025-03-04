class CreateGoogleAppUsages < ActiveRecord::Migration[8.0]
  def change
    create_table :google_app_usages do |t|
      t.string :app_name, null: false
      t.integer :quantity, null: false
      t.references :integration, null: false, foreign_key: true
      t.timestamps
    end

    add_index :google_app_usages, :app_name, unique: true
  end
end
