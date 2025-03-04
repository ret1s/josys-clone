# frozen_string_literal: true

require "net/http"
require "json"
require "logger"

class GoogleService
  ADMIN_API_URL = "https://admin.googleapis.com/admin/directory/v1"
  REPORT_API_URL = "https://admin.googleapis.com/admin/reports/v1"
  TOKEN_URL = "https://oauth2.googleapis.com/token"

  def self.get_all_users(access_token, integration_id)
    uri = URI(ADMIN_API_URL + "/users")
    params = { customer: "my_customer" }
    uri.query = URI.encode_www_form(params)
    req = Net::HTTP::Get.new(uri)
    req["Authorization"] = "Bearer #{access_token}"
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      JSON.parse(res.body)
    elsif res.code == "401"
      new_access_token = refresh_access_token(integration_id)
      get_all_users(new_access_token, integration_id)
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end

  def self.view_app_usage(access_token, user_key, integration_id)
    uri = URI(REPORT_API_URL + "/activity/users/" + "#{user_key}" + "/applications/token")
    integration = Integration.find(integration_id)
    end_time = Time.now.utc.iso8601
    start_time = integration.credentials.first["last_view_app_usage"] || (Time.now - 30.day).utc.iso8601
    params = {
      eventName: "authorize",
      access_token: access_token,
      start_time: start_time,
      end_time: end_time
    }
    uri.query = URI.encode_www_form(params)
    req = Net::HTTP::Get.new(uri)
    req["Authorization"] = "Bearer #{access_token}"
    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end
    if res.is_a?(Net::HTTPSuccess)
      response_body = JSON.parse(res.body)
      if response_body["items"]
        app_usage_data = response_body["items"].group_by { |item| item["events"].first["parameters"].find { |param| param["name"] == "app_name" }["value"] }.transform_values(&:count)
        app_usage_data.each do |app_name, usage_count|
          google_app_usage = GoogleAppUsage.find_or_initialize_by(app_name: app_name, integration_id: integration_id)
          google_app_usage.quantity = google_app_usage.new_record? ? usage_count : google_app_usage.quantity + usage_count
          google_app_usage.save
        end
      end
      integration.credentials.first["last_view_app_usage"] = end_time
      byebug
      integration.save
      JSON.parse(res.body)
    elsif res.code == "401"
      new_access_token = refresh_access_token(integration_id)
      view_app_usage(new_access_token, user_key, integration_id)
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end

  def self.refresh_access_token(integration_id)
    credentials = Integration.find(integration_id).credentials.first
    uri = URI(TOKEN_URL)
    req = Net::HTTP::Post.new(uri)
    req.set_form_data(
      client_id: credentials["client_id"],
      client_secret: credentials["client_secret"],
      refresh_token: credentials["refresh_token"],
      grant_type: "refresh_token"
    )

    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end

    if res.is_a?(Net::HTTPSuccess)
      new_access_token = JSON.parse(res.body)["access_token"]
      credentials["access_token"] = new_access_token
      Integration.find(integration_id).update(credentials: [credentials])
      new_access_token
    else
      raise "Error: #{res.code} - #{res.body}"
    end
  end
end
