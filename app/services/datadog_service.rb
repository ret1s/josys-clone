# frozen_string_literal: true

require "net/http"
require "json"
require "logger"

class DatadogService
  API_URL_V1 = "https://api.datadoghq.com/api/v1"
  API_URL_V2 = "https://api.datadoghq.com/api/v2"
  LOGGER = Logger.new(STDOUT)

  def self.get_workspace_id(api_key, app_key)
    uri = URI(API_URL_V1 + "/org")
    req = Net::HTTP::Get.new(uri)
    req["DD-API-KEY"] = api_key
    req["DD-APPLICATION-KEY"] = app_key
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)["orgs"].first["public_id"]
    else
      raise "Invalid credentials: #{res.code} - #{res.body}"
    end
  end

  def self.get_all_users(api_key, app_key)
    users = []
    uri = URI(API_URL_V2 + "/users?filter[status]=Active,Pending&page[size]=100")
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

  def self.disable_user(user_id, api_key, app_key)
    uri = URI(API_URL_V2 + "/users/#{user_id}")
    req = Net::HTTP::Delete.new(uri)
    req["DD-API-KEY"] = api_key
    req["DD-APPLICATION-KEY"] = app_key
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    # if res.is_a?(Net::HTTPSuccess)
    #   JSON.parse(res.body)
    # else
    #   puts("Error: #{res.code} - #{res.body}")
    # end
  end

  def self.update_user(user_id, api_key, app_key, name, email, disabled)
    debugger
    uri = URI(API_URL_V2 + "/users/#{user_id}")
    req = Net::HTTP::Patch.new(uri)
    req["DD-API-KEY"] = api_key
    req["DD-APPLICATION-KEY"] = app_key
    req["Content-Type"] = "application/json"

    req.body = {
      data: {
        id: user_id,
        type: "users",
        attributes: {
          name: name,
          email: email,
          disabled: disabled
        }
      }
    }.to_json

    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end

    LOGGER.info("Response: #{res.code} - #{res.body}")

    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    else
      puts("Error: #{res.code} - #{res.body}")
    end
  end
end
