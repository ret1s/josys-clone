# frozen_string_literal: true

require "net/http"
require "json"
require "logger"

class DatadogService
  API_URL = "https://api.datadoghq.com/api/v2/users"

  def self.get_all_users
    uri = URI(API_URL)
    req = Net::HTTP::Get.new(uri)
    req["DD-API-KEY"] = ENV["DATADOG_API_KEY"]
    req["DD-APPLICATION-KEY"] = ENV["DATADOG_APP_KEY"]
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end

  def self.get_active_users
    all_users = get_all_users
    logger = Logger.new(STDOUT)
    logger.level = Logger::INFO
    user = all_users["data"].find { |user| user["attributes"]["disabled"] == false }
    user
  end
end
