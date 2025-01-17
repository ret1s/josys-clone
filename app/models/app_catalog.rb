# frozen_string_literal: true

class AppCatalog < ApplicationRecord
  has_many :integrations, foreign_key: :app_id, dependent: :destroy
  validates :name, presence: true, uniqueness: true
  validates :integration_type, presence: true

  after_destroy :reset_table_sequence

  private

  def reset_table_sequence
    reset_sequence(self.class.table_name)
  end
end
