class RedefineReferenceBetweenUserAndEmployee < ActiveRecord::Migration[8.0]
  def change
    remove_reference :employees, :user_id, index: true
    add_reference :users, :employee, foreign_key: true, null: false
  end
end
