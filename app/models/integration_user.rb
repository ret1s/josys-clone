class IntegrationUser < ApplicationRecord
  belongs_to :integration, class_name: "Integration"
  belongs_to :user, class_name: "User", foreign_key: :matching_user_id, optional: true
  validates :integration_info, presence: true
  validates :integration_id, presence: true
  validates :matching_user_id, numericality: true, allow_nil: true
end
