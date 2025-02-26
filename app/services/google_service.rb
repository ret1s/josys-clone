# frozen_string_literal: true

require "net/http"
require "json"
require "logger"

class GoogleService
  API_URL = "https://admin.googleapis.com/admin/directory/v1/users"

  def self.get_all_users(access_token)
    uri = URI(API_URL)
    params = { customer: "my_customer" }
    uri.query = URI.encode_www_form(params)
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
