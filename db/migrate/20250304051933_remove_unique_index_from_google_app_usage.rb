class RemoveUniqueIndexFromGoogleAppUsage < ActiveRecord::Migration[8.0]
  def change
    remove_index :google_app_usages, name: "index_google_app_usages_on_app_name"
  end
end
