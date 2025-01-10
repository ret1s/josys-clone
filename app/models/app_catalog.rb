# frozen_string_literal: true

class AppCatalog < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :integrationType, presence: true
end
