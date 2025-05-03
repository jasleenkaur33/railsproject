require 'net/http'
require 'json'

class WeatherService
  BASE_URL = "https://api.weatherbit.io/v2.0/current"
  API_KEY = ENV["2587f4c8054043938df9760cb33865f7"] || "your_api_key_here" # Replace or set in .env

  def get_weather(city_name)
    uri = URI("#{BASE_URL}?city=#{city_name}&key=#{API_KEY}")
    response = Net::HTTP.get(uri)
    JSON.parse(response)
  rescue => e
    Rails.logger.error "Weather API error: #{e.message}"
    nil
  end
end
