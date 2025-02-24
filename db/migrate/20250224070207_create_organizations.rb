class CreateOrganizations < ActiveRecord::Migration[8.0]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.timestamps
    end

    add_reference :users, :organization, foreign_key: true, null: false
  end
end
