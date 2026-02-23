class AddDurationToSearchjoySearches < ActiveRecord::Migration[8.1]
  def change
    add_column :searchjoy_searches, :duration, :integer
  end
end
