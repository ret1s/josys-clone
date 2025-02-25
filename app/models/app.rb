# frozen_string_literal: true

class App < ApplicationRecord
  has_many :integrations, dependent: :destroy
  validates :name, presence: true, uniqueness: true
  validates :integration_type, presence: true
end
