class IntegrationUser < ApplicationRecord
  belongs_to :integration
  belongs_to :employee, optional: true
  validates :integration_info, presence: true
  validates :employee_id, numericality: true, allow_nil: true
end
