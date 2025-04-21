class AddRealToCities < ActiveRecord::Migration[8.0]
  def change
    add_column :cities, :real, :boolean
  end
end
