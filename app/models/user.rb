# frozen_string_literal: true

class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :OmniAuth
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_secure_password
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
  validates :password, presence: true, length: { minimum: 6 }

  # Associations
  has_many :devices
  has_and_belongs_to_many :owned_integrations, class_name: "Integration", join_table: "integration_owners"
  # Callbacks
  before_save :downcase_email

  private

  def downcase_email
    self.email = email.downcase
  end
end
