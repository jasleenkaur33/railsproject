class CreateWeatherReports < ActiveRecord::Migration[8.0]
  def change
    create_table :weather_reports do |t|
      t.references :city, null: false, foreign_key: true
      t.float :temperature
      t.string :condition
      t.datetime :recorded_at

      t.timestamps
    end
  end
end
