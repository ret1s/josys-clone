# frozen_string_literal: true

class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :OmniAuth
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :integrations, foreign_key: :provisioner_id, destroy: :destroy
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }
end
