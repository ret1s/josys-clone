class CreateIntegrationUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :integration_users do |t|
      t.string :integration_info, null: false
      t.timestamps
    end
  end
end
