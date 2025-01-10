# frozen_string_literal: true

class Device < ApplicationRecord
  belongs_to :user, optional: true

  validates :assetNumber, presence: true, uniqueness: true
  validates :deviceStatus, presence: true
  # validates :deviceType
  # validates :manufacturer
  # validates :modelNumber
  # validates :modelName
  # validates :operatingSystem
  # validates :assignee
  # validates :assignedDate
end
