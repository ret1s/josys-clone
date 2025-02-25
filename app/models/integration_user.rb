class IntegrationUser < ApplicationRecord
  belongs_to :integration
  belongs_to :employee, optional: true
  validates :integration_info, presence: true
end
