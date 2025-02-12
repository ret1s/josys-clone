# frozen_string_literal: true

require "net/http"
require "json"

class BitbucketService
  API_URL = "https://api.bitbucket.org/2.0"

  def self.get_all_users(workspace_name, access_token)
    uri = URI("#{API_URL}/workspaces/#{workspace_name}/members")
    req = Net::HTTP::Get.new(uri)
    req["Authorization"] = "Bearer #{access_token}"
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end
end
