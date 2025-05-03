module CitiesHelper
    def icon_for_condition(condition)
      case condition.downcase
      when "clear sky", "sunny"
        "☀️"  # Sun icon
      when "cloudy"
        "☁️"  # Cloud icon
      when "rain", "shower rain", "thunderstorm"
        "🌧️"  # Rain icon
      when "snow"
        "❄️"  # Snowflake icon
      when "mist"
        "🌫️"  # Mist icon
      else
        "🌤️"  # Default icon (partly cloudy)
      end
    end
  end
  