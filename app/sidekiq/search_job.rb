class SearchJob
  include Sidekiq::Job

  def perform(*args)
    @products = recommended_products
    @product = @products.sample

    return unless @product 


    Turbo::StreamsChannel.broadcast_update_to(
      "recommended_products_list",
      target: "recommended_product",
      content: ApplicationController.render(
        partial: "products/recommended_list",
        locals: { product:  @product }
      )
    )
  end

  def recommended_products
    current_user = User.find_by_id(1)
    return @products = Product.none unless current_user

    search_ids = Searchjoy::Search.where(user_id: current_user.id).pluck(:id)
    
    top_conversion_ids = Searchjoy::Conversion.where(search_id: search_ids)
                                              .where.not(duration: nil)
                                              .order(duration: :desc)
                                              .limit(10)
                                              .pluck(:convertable_id)

    fav_category_ids = Product.where(id: top_conversion_ids).pluck(:category_id).uniq

    @recommended_by_category = Product.where(category_id: fav_category_ids)
                                      .where.not(id: top_conversion_ids)
                                      .limit(6)

    @wish_products = current_user.wishlist.products
                                 .where.not(id: top_conversion_ids)
                                 .limit(6)
    @products = (@recommended_by_category + @wish_products).uniq.first(20)
  end

end
