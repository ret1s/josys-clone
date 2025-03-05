class GoogleAppUsage < ApplicationRecord
  validates :app_name, presence: true
  validates :quantity, presence: true
  belongs_to :integration
  validate :integration_must_be_google

  private

  def integration_must_be_google
    app_name = App.find(Integration.find(integration.id).app_id).name
    unless app_name == "Google" 
      errors.add(:integration, "must be associated with a Google integration")
    end
  end

end
