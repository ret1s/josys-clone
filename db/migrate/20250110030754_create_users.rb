class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :department
      t.string :title
      t.string :userCategory
      t.string :status, null: false
      t.string :devices, null: false
      t.date :startDate
      t.date :endDate
      t.string :workLocation
      t.text :additionalInfo
      t.string :role, null: false
      t.string :password_digest, null: false

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
