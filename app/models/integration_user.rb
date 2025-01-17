class IntegrationUser < ApplicationRecord
  validates :integration_info, presence: true
  validates :integration_id, presence: true
  belongs_to :integration, class_name: "Integration"

  after_destroy :reset_table_sequence

  private

  def reset_table_sequence
    reset_sequence(self.class.table_name)
  end
end
