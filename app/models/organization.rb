class Organization < ApplicationRecord
  has_many :employees, dependent: :destroy
  has_many :users, dependent: :destroy
  validates :name, presence: true, uniqueness: true
end
