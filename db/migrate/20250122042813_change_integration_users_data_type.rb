class ChangeIntegrationUsersDataType < ActiveRecord::Migration[8.0]
  def change
    change_column :integration_users, :integration_info, :json
  end
end
