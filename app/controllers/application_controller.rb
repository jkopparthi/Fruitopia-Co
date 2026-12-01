class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?

  helper_method :cart, :cart_count, :cart_lines, :cart_subtotal

  private

  # The cart lives in the session as { "product_id" => quantity }.
  def cart
    session[:cart].is_a?(Hash) ? session[:cart] : {}
  end

  def save_cart(items)
    session[:cart] = items
  end

  def cart_count
    cart.values.sum
  end

  # Returns [[product, quantity], ...] for products that are still for sale.
  def cart_lines
    products = Product.active.where(id: cart.keys).includes(image_attachment: :blob).index_by { |p| p.id.to_s }
    cart.filter_map { |id, quantity| [ products[id], quantity ] if products[id] }
  end

  def cart_subtotal
    cart_lines.sum { |product, quantity| product.current_price * quantity }
  end

  def configure_permitted_parameters
    keys = %i[first_name last_name phone street_address city postal_code province_id]
    devise_parameter_sanitizer.permit(:sign_up, keys: keys)
    devise_parameter_sanitizer.permit(:account_update, keys: keys)
  end
end
