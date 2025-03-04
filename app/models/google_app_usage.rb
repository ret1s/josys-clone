class GoogleAppUsage < ApplicationRecord
  validates :app_name, presence: true
  validates :quantity, presence: true
  belongs_to :integration
end
