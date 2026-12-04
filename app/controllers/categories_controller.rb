class CategoriesController < ApplicationController
  def show
    @category = Category.find(params[:id])
    @products = @category.products.active.includes(image_attachment: :blob)
                         .order(:name).page(params[:page]).per(ProductsController::PER_PAGE)
  end
end
