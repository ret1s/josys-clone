class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    remove_reference :users, :organization, foreign_key: true
    remove_column :users, :is_admin
    add_index :organizations, :name, unique: true
    create_table :employees do |t|
      t.string :email, null: false
      t.timestamps
    end
    add_reference :employees, :organization, foreign_key: true, null: false
  end
end
