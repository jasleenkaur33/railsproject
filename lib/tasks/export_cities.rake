namespace :export do
    desc "Export all cities to a CSV file"
    task cities: :environment do
      require 'fileutils'
  
      export_dir = "lib/exports"
      FileUtils.mkdir_p(export_dir)
  
      filepath = "#{export_dir}/cities_export.csv"
      IO.write(filepath, City.to_csv)
  
      puts "✅ Cities exported to #{filepath}"
    end
  end
  