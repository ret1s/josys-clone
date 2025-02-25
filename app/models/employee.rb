class Employee < ApplicationRecord
  belongs_to :organization
  belongs_to :user, optional: true
  validates :email, presence: true, uniqueness: true
end
