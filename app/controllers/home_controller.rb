class HomeController < ApplicationController
  def index
    require 'net/http'
    require 'json'

    @url = 'https://data.api.xweather.com/airquality/minneapolis,mn?format=json&client_id=TXfd8ZHikgFNyNhhD1yrN&client_secret=iF7cb3BWE46ClobIXznxCoJe0UjfO2Kp9KRUA343'
    @uri = URI(@url)
    @response = Net::HTTP.get(@uri)
    @output = JSON.parse(@response)

    # Safely dig into the structure
    @aqi_value = @output.dig("response", 0, "periods", 0, "aqi")
  end
end
