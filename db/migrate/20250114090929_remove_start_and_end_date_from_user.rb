class RemoveStartAndEndDateFromUser < ActiveRecord::Migration[8.0]
  def change
    remove_columns :users, :startDate, :endDate
    drop_table :devices
  end
end
