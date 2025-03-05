class RefreshGoogleDataAllJob < ApplicationJob
  queue_as :default

  def perform(*args)
    google_integrations = Integration.where(app_id: App.find_by(name: "Google").id)
    google_integrations.each do |integration|
      RefreshGoogleDataJob.perform_later(integration.id)
    end
  end
end
