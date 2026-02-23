



class OrdersController < ApplicationController
  before_action :set_products, only: [:new, :create]

  def new
    @order = current_user.orders.build
  end


  def index
    @orders = current_user.orders
  end


  def create
    ActiveRecord::Base.transaction do
      @order = current_user.orders.create!(order_params)
      @products.each { |p| @order.order_items.create!(product: p) }
      total_amount = (@products.sum(:price) * 100).to_i

      # @payment_intent = Stripe::PaymentIntent.create({
      #   amount: total_amount,
      #   currency: 'usd',
      #   customer: find_or_create_stripe_customer.id,
      #   metadata: { order_id: @order.id },
      #   automatic_payment_methods: { enabled: true }
      # })

      # @order.update!(stripe_payment_intent_id: @payment_intent.id)
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_order", 
            partial: "orders/order_completed",
            locals: { order: @order  }
            # clientSecret: @payment_intent.client_secret
          )
        end
        format.html { redirect_to @order } 
      end
    end
  rescue Stripe::StripeError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end



  private

  def find_or_create_stripe_customer
    if current_user.stripe_customer_id.present?
      Stripe::Customer.retrieve(current_user.stripe_customer_id)
    else
      customer = Stripe::Customer.create(email: current_user.email_address, name: current_user.full_name)
      current_user.update(stripe_customer_id: customer.id)
      customer
    end
  end

  def set_products
    ids = params.dig(:order, :product_ids) || params[:product_ids]
    @products = Product.where(id: ids)
  end

  def order_params
    params.require(:order).permit(:amount_cents, :order_date, :order_status,
     :payment_method, :payment_status, :shipping_address,
      :status, :stripe_charge_id, :total_price_cents,
       :tracking_number,
        product_ids: []
    )
  end
end

