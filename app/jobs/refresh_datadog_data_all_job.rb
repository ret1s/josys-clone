class RefreshDatadogDataAllJob < ApplicationJob
  include EncryptionHelper
  queue_as :default

  def perform(*args)
    datadog_integrations = Integration.where(app_id: App.find_by(name: "Datadog").id)
    datadog_integrations.each do |integration|
      RefreshDatadogDataJob.perform_later(integration.id)
    end
  end
end
