class CreateDevices < ActiveRecord::Migration[8.0]
  def change
    create_table :devices do |t|
      t.string :assetNumber, null: false
      t.string :deviceStatus, null: false
      t.string :deviceType
      t.string :manufacturer
      t.string :modelNumber
      t.string :modelName
      t.string :operatingSystem
      t.string :assignee
      t.date :assignedDate
      t.references :user, foreign_key: true

      t.timestamps
    end
  end
end
