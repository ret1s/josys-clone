# frozen_string_literal: true

require "net/http"
require "json"
require "logger"

class DatadogService
  API_URL = "https://api.datadoghq.com/api/v2/users"

  def self.get_all_users(api_key, app_key)
    uri = URI(API_URL + "?filter[status]=Active")
    req = Net::HTTP::Get.new(uri)
    req["DD-API-KEY"] = api_key
    req["DD-APPLICATION-KEY"] = app_key
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end

  def self.get_active_users(api_key, app_key)
    all_users = get_all_users(api_key, app_key)
    logger = Logger.new(STDOUT)
    logger.level = Logger::INFO
    user = all_users["data"].find { |user| user["attributes"]["title"] != "" }
    logger.info("Nums of user: " + all_users["data"].size.to_s)
    user
  end

  def self.disable_users(user_id, api_key, app_key)
    uri = URI(API_URL + "/#{user_id}")
    req = Net::HTTP::Delete.new(uri)
    req["DD-API-KEY"] = api_key
    req["DD-APPLICATION-KEY"] = app_key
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
