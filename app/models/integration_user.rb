class IntegrationUser < ApplicationRecord
  validates :integration_info, presence: true
  validates :integration_id, presence: true
  belongs_to :integration, class_name: "Integration"
end
