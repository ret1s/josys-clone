class RefreshBitbucketDataAllJob < ApplicationJob
  include EncryptionHelper
  queue_as :default

  def perform(*args)
    bitbucket_integrations = Integration.where(app_id: App.find_by(name: "Bitbucket").id)
    bitbucket_integrations.each do |integration|
      RefreshBitbucketDataJob.perform_later(integration.id)
    end
  end
end
