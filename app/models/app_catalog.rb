# frozen_string_literal: true

class AppCatalog < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :integration_type, presence: true
end
