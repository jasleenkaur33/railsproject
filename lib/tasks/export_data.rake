require 'csv'

namespace :export do
  desc "Export cities and their weather reports to CSV"
  task weather_data: :environment do
    filepath = Rails.root.join("lib/exports/weather_report.csv")
    FileUtils.mkdir_p(File.dirname(filepath))

    CSV.open(filepath, "w") do |csv|
      csv << ["City Name", "Country", "Pin Code", "Recorded At", "Temperature (°C)", "Condition"]

      City.includes(:weather_reports).find_each do |city|
        city.weather_reports.each do |report|
          csv << [city.name, city.country, city.pin_code, report.recorded_at, report.temperature, report.condition]
        end
      end
    end

    puts "Exported to #{filepath}"
  end
end
