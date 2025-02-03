class RenameAppCatalogToApp < ActiveRecord::Migration[8.0]
  def change
    rename_table :app_catalogs, :apps
  end
end
