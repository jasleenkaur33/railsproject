require 'csv'

class City < ApplicationRecord
    has_many :weather_reports, dependent: :destroy
  def self.to_csv
    attributes = %w{name country pin_code real}

    CSV.generate(headers: true) do |csv|
      csv << attributes

      all.find_each do |city|
        csv << attributes.map { |attr| city.send(attr) }
      end
    end
  end
end
