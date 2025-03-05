class GetBitbucketDataJob < ApplicationJob
  include BitbucketDataHelper
  queue_as :default

  def perform(access_token, workspace_name, integration_id)
    process_bitbucket_data(access_token, integration_id, workspace_name)
  end
end
