# frozen_string_literal: true

class Integration < ApplicationRecord
  belongs_to :app, class_name: "AppCatalog"
  belongs_to :provisioner, class_name: "User"
  has_many :integration_users, foreign_key: :integration_id, dependent: :destroy
  validates :label, presence: true
  validates :app_id, presence: true
  validates :provisioner_id, presence: true
  validates :credentials, presence: true
  validates :last_refresh_at, presence: true
  validates :workspace_id, presence: true, uniqueness: true

  after_destroy :reset_table_sequence

  private

  def reset_table_sequence
    reset_sequence(self.class)
  end
end
