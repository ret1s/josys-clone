# frozen_string_literal: true

class Integration < ApplicationRecord
  belongs_to :app
  belongs_to :provisioner, class_name: "User"
  has_many :integration_users, dependent: :destroy
  has_many :google_app_usage, dependent: :destroy
  validates :label, presence: true
  validates :credentials, presence: true
  validates :last_refresh_at, presence: true
  validates :workspace_id, presence: true
  validate :app_must_be_google

  private

  def app_must_be_google
    errors.add(:app, "must be Google") unless app&.name == "Google"
  end
end
