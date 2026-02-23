
















class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      
      t.references :user, null: false, foreign_key: true
      t.string :order_status 
      t.datetime :order_date
      t.timestamps
    end
  end
end
