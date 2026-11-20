class ProductsController < ApplicationController
  PER_PAGE = 12
  FILTERS = { "sale" => :on_sale, "new" => :new_arrivals, "updated" => :recently_updated }.freeze

  # Front page: all products, newest first, with keyword search, category search and filters.
  def index
    @filter = params[:filter] if FILTERS.key?(params[:filter])
    @keyword = params[:keyword].to_s.strip
    @selected_category = Category.find_by(id: params[:category_id]) if params[:category_id].present?

    products = Product.active.includes(:category, image_attachment: :blob)
    products = products.where(category_id: @selected_category.id) if @selected_category
    products = products.matching(@keyword)
    products = products.public_send(FILTERS[@filter]) if @filter
    @products = products.order(created_at: :desc, id: :desc).page(params[:page]).per(PER_PAGE)
  end

  def show
    @product = Product.active.includes(:category, :tags).find(params[:id])
  end
end
