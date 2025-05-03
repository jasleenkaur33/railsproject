class CitiesController < ApplicationController
  helper CitiesHelper
  
  def index
    # Initialize @cities to fetch all cities first
    @cities = City.all

    # Filter by city name if provided
    @cities = @cities.where("name LIKE ?", "%#{params[:city_name]}%") if params[:city_name].present?
    
    # Filter by pin code if provided
    @cities = @cities.where("pin_code LIKE ?", "%#{params[:pin_code]}%") if params[:pin_code].present?
    
    # Filter by weather condition if provided
    if params[:weather_condition].present?
      @cities = @cities.joins(:weather_reports).where(weather_reports: { condition: params[:weather_condition] }).distinct
    end
    
    # Filter by date range if both start and end dates are provided
    if params[:start_date].present? && params[:end_date].present?
      @cities = @cities.joins(:weather_reports).where(weather_reports: { recorded_at: params[:start_date]..params[:end_date] }).distinct
    end

    # Paginate the cities, 10 per page
    @cities = @cities.page(params[:page]).per(10)

    # Fetch weather data for the first city if there are cities available
    if @cities.any?
      city_name = @cities.first.name
      weather_service = WeatherService.new
      response = weather_service.get_weather(city_name)
  
      # Handle the weather API response
      if response && response["data"]
        @weather = response
      else
        flash[:alert] = "Could not fetch weather data. Please try again later."
        @weather = nil
      end
    else
      flash[:alert] = "No cities found matching your search or filter."
    end
  end
end
