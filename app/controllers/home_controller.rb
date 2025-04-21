class HomeController < ApplicationController
  def index
    @cities = City.all  # assuming City is your model
    @aqi_value = 42     # or however you fetch AQI
  end
end
