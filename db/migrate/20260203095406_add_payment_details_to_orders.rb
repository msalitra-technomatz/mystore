


















class AddPaymentDetailsToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :payment_method, :string
    add_column :orders, :stripe_charge_id, :string
    add_column :orders, :amount_cents, :integer
    add_column :orders, :payment_status, :integer, default: 'pending'
  end
end
