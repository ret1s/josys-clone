# frozen_string_literal: true

class User < ActiveRecord::Base
  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :department
  validates :title
  validates :userCategory

  # Associations

  # Callbacks
  before_save :downcase_email

  private

  def downcase_email
    self.email = email.downcase
  end
end
