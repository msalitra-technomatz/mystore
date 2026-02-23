















class WishlistsController < ApplicationController
  before_action :set_wishlist


  def show
    @wishlist = current_user.wishlist
    @products = @wishlist.products
  end

def create
  @product = Product.find(params[:product_id])
  @item = @wishlist.wishlist_items.find_or_create_by(product: @product)

  respond_to do |format|
    format.html { redirect_back fallback_location: root_path, notice: "Added" }
    format.turbo_stream do
      render turbo_stream: turbo_stream.replace(
        "wishlist_button_#{@product.id}",
        partial: "products/button",
        locals: { product: @product, item: @item }
      )
    end
  end
end


  def destroy
    @wishlist_item = WishlistItem.find(params[:id])
    @product = @wishlist_item.product # Keep a reference to the product before destroying the item
    @wishlist_item.destroy

    respond_to do |format|
      format.html { redirect_back fallback_location: root_path, notice: "Removed" }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "wishlist_button_#{@product.id}",
          partial: "products/button", 
          locals: { product: @product, item: nil }
        )
      end
    end
  end

  def send_wish
    @user_list = User.joins(
      User.sanitize_sql_array([
        "INNER JOIN conversations ON 
        (users.id = conversations.sender_id AND conversations.receiver_id = ?) OR 
        (users.id = conversations.receiver_id AND conversations.sender_id = ?)",
        current_user.id, current_user.id
      ])).distinct
    # ids = params.dig(:order, :product_ids) || params[:product_ids]
    # @products = Product.where(id: ids)
  end


  private

  def set_wishlist
    @wishlist = Current.user.wishlist || Current.user.create_wishlist!
  end
end
