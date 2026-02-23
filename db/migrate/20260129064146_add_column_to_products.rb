class AddColumnToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :discription, :string
    add_column :products, :price, :integer
  end
end
