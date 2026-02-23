











class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  before_action :set_product, only: %i[ show edit update destroy ]



  def index
    @query = params[:query]
    @page = (params[:page] || 1).to_i
    per_page = 2

    if params[:query]&.present?
      @products = Product.where("LOWER(name) LIKE ?", "%#{params[:query].downcase}%")
       @search = Searchjoy::Search.create(
        search_type: "Product",
        query: params[:query],
        results_count: @products.count,
        user: current_user
      )
    else
      products = Product.all
      @products = products.offset((@page - 1) * per_page).limit(per_page)
      @next_page = @products.count == per_page ? @page + 1 : nil
    end



    respond_to do |format|
      format.html
      format.turbo_stream 
    end
  end
  # app/controllers/products_controller.rb

  def show
    if params[:search_id]
      search = Searchjoy::Search.find(params[:search_id])
      @conversion = search.convert(@product)
    end
  end

  def new
    @product = Product.new
  end



  def recommended_products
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


  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end


  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end

  private
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [ :name, :discription, :product_image ])
    end
end
