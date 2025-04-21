require 'csv'

class WeatherReport < ApplicationRecord
  belongs_to :city

  def self.to_csv
    attributes = %w[id city_name temperature condition recorded_at]

    CSV.generate(headers: true) do |csv|
      csv << attributes

      all.includes(:city).find_each do |report|
        csv << [
          report.id,
          report.city.name,
          report.temperature,
          report.condition,
          report.recorded_at
        ]
      end
    end
  end
end
