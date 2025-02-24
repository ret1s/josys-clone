class Organization < ApplicationRecord
  has_many :users, foreign_key: :organization_id, dependent: :destroy
  validates :name, presence: true
end
