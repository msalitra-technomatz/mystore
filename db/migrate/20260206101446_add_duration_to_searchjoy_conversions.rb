class AddDurationToSearchjoyConversions < ActiveRecord::Migration[8.1]
  def change
    add_column :searchjoy_conversions, :duration, :integer
  end
end
