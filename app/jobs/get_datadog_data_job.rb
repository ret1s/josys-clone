class GetDatadogDataJob < ApplicationJob
  include DatadogDataHelper
  queue_as :default

  def perform(api_key, app_key, integration_id)
    process_datadog_data(api_key, app_key, integration_id)
  end
end
