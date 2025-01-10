# frozen_string_literal: true

class Integration < ApplicationRecord
  belongs_to :app_catalog
  validates :label, presence: true
  validates :appCatalogId, presence: true

  has_many :users
  has_and_belongs_to_many :owners, class_name: "User", join_table: "integration_owners"
end
