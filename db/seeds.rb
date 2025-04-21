require 'faker'

# Step 1: Create cities with Faker
puts "Seeding cities with Faker data..."

50.times do
  city_name = Faker::Address.city
  country = Faker::Address.country
  pin_code = Faker::Address.zip_code

  City.create!(name: city_name, country: country, pin_code: pin_code)
  puts "Created city: #{city_name}, #{country}, Pin Code: #{pin_code}"
end

puts "Cities seeded successfully."

# Step 2: Seeding weather data from 01.04.2024 to 10.04.2024
puts "Seeding weather data for each city from 01.04.2024 to 10.04.2024..."

# List of sample weather conditions
weather_conditions = [
  "Clear sky", "Few clouds", "Scattered clouds", "Broken clouds", "Shower rain",
  "Rain", "Thunderstorm", "Snow", "Mist"
]

City.all.each do |city|
  (Date.new(2024, 4, 1)..Date.new(2024, 4, 10)).each do |date|
    temperature = Faker::Number.between(from: -10, to: 40) # Random temperature
    condition = weather_conditions.sample

    city.weather_reports.create!(
      temperature: temperature,
      condition: condition,
      recorded_at: date
    )
  end

  puts "Created 10 weather reports for city: #{city.name}"
end

puts "Weather data seeded successfully."

# Step 3: Check if all cities have weather data
puts "Checking if all cities have weather data..."

cities_without_weather = City.left_outer_joins(:weather_reports).where(weather_reports: { id: nil })

if cities_without_weather.any?
  puts "The following cities have no weather data:"
  cities_without_weather.each do |city|
    puts "#{city.name}, #{city.country}"
  end
else
  puts "✅ All cities have weather data."
end
