# frozen_string_literal: true

class User < ActiveRecord::Base
  # Validations
  validates :name, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :department
  validates :title
  validates :userCategory
  validates :status, presence: true
  validates :devices, presence: true
  validates :startDate
  validates :endDate
  validates :workLocation
  validates :additionalInfo
  validates :role, presence: true

  # Associations

  # Callbacks
  before_save :downcase_email

  private

  def downcase_email
    self.email = email.downcase
  end
end
