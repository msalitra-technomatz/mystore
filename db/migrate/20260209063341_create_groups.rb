class CreateGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :groups do |t|
      t.string :name
      t.integer :created_by_id
      t.boolean :is_private

      t.timestamps
    end
  end
end
