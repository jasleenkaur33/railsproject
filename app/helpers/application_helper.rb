# In your helper (e.g., `application_helper.rb`):
module ApplicationHelper
    def icon_for_condition(condition)
      case condition.downcase
      when "sunny"
        "☀️"
      when "rainy"
        "🌧️"
      when "cloudy"
        "☁️"
      when "stormy"
        "🌩️"
      when "snowy"
        "❄️"
      else
        "🌤️"
      end
    end
  end
  