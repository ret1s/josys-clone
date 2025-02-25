# frozen_string_literal: true

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :integrations, foreign_key: :provisioner_id, dependent: :destroy
  has_many :integration_users, foreign_key: :matching_user_id, dependent: :destroy
  has_one :employee, dependent: :destroy
  belongs_to :organization
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }
end
