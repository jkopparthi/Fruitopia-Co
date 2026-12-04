class CartItemsController < ApplicationController
  # POST /cart_items  (product_id, quantity)
  def create
    product = Product.active.find(params[:product_id])
    wanted = [ params.fetch(:quantity, 1).to_i, 1 ].max

    if product.stock_quantity < 1
      redirect_back fallback_location: product_path(product), alert: "Sorry, #{product.name} is out of stock."
      return
    end

    items = cart.dup
    key = product.id.to_s
    items[key] = [ items.fetch(key, 0) + wanted, product.stock_quantity ].min
    save_cart(items)
    redirect_back fallback_location: cart_path, flash: { success: "#{product.name} was added to your cart." }
  end

  # PATCH /cart_items/:product_id  (quantity)
  def update
    product = Product.active.find(params[:product_id])
    quantity = params[:quantity].to_i

    if quantity < 1
      redirect_to cart_path, alert: "Quantity must be at least 1. Use Remove to take an item out of your cart."
    elsif quantity > product.stock_quantity
      redirect_to cart_path, alert: "Only #{product.stock_quantity} of #{product.name} are in stock."
    else
      items = cart.dup
      items[product.id.to_s] = quantity
      save_cart(items)
      redirect_to cart_path, flash: { success: "Quantity updated." }
    end
  end

  # DELETE /cart_items/:product_id  (independent of quantity editing)
  def destroy
    items = cart.dup
    items.delete(params[:product_id].to_s)
    save_cart(items)
    redirect_to cart_path, flash: { success: "Item removed from your cart." }
  end
end
