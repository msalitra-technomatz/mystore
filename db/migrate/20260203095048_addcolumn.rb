class Addcolumn < ActiveRecord::Migration[8.1]
   def change
    # Users enhancements
    add_column :users, :full_name, :string
    add_column :users, :phone_number, :string
    add_column :users, :role, :string, default: 'customer'
    add_column :users, :stripe_customer_id, :string

    # Orders enhancements
    add_column :orders, :shipping_address, :text
    add_column :orders, :tracking_number, :string
    add_column :orders, :total_price_cents, :integer, default: 0
    add_column :orders, :completed_at, :datetime

    # Products enhancements
    add_column :products, :stock_quantity, :integer, default: 0
    add_column :products, :sku, :string
    add_index  :products, :sku, unique: true
    add_column :products, :slug, :string
    add_index  :products, :slug, unique: true
    add_column :products, :active, :boolean, default: true

    # Wishlists enhancements
    add_column :wishlists, :name, :string, default: "My Wishlist"
    add_column :wishlists, :public, :boolean, default: false
  end
end
