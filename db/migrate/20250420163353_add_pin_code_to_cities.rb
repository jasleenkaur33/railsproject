class AddPinCodeToCities < ActiveRecord::Migration[6.0]
  def change
    unless column_exists?(:cities, :pin_code)
      add_column :cities, :pin_code, :string
    end
  end
end
