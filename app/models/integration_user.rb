class IntegrationUser < ApplicationRecord
  belongs_to :integration
  belongs_to :user, foreign_key: :matching_user_id, optional: true
  validates :integration_info, presence: true
  validates :matching_user_id, numericality: true, allow_nil: true
end
