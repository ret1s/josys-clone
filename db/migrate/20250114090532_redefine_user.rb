class RedefineUser < ActiveRecord::Migration[8.0]
  def change
    remove_columns :users, :department, :title, :additionalInfo, :devices, :role, :status, :workLocation, :userCategory
  end
end
