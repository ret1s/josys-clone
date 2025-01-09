class Admin < ActiveRecord::Base
  has_secure_password

  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true
  validates :password_confirmation, presence: true

  # Associations

  # Callbacks
  before_save :downcase_email
end
