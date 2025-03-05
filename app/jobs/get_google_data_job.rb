class GetGoogleDataJob < ApplicationJob
  include GoogleDataHelper
  queue_as :default

  def perform(access_token, integration_id)
    process_google_data(access_token, integration_id)
  end
end
