class CheckoutsController < ApplicationController
  before_action :authenticate_customer!
  before_action :require_items_in_cart

  # Shows the shipping form and an invoice with taxes for the customer's province.
  def new
    @order = build_order(current_customer.province, default_shipping)
  end

  def create
    province = Province.find_by(id: order_params[:province_id]) || current_customer.province
    @order = build_order(province, shipping_params)

    if params[:preview].present?
      # "Update taxes" button: redisplay the invoice for the chosen province without saving.
      render :new
    elsif lines_exceed_stock?
      redirect_to cart_path, alert: "Some items are no longer available in the quantity you chose. Please review your cart."
    elsif place_order(@order)
      redirect_to order_path(@order), flash: { success: "Thank you! Your order ##{@order.id} has been placed." }
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def require_items_in_cart
    redirect_to cart_path, alert: "Your cart is empty." if cart_lines.empty?
  end

  def build_order(province, shipping)
    Order.build_for(customer: current_customer, province: province, shipping: shipping, lines: cart_lines)
  end

  def default_shipping
    { shipping_street: current_customer.street_address, shipping_city: current_customer.city,
      shipping_postal_code: current_customer.postal_code }
  end

  def order_params
    params.fetch(:order, {}).permit(:shipping_street, :shipping_city, :shipping_postal_code, :province_id)
  end

  def shipping_params
    order_params.slice(:shipping_street, :shipping_city, :shipping_postal_code).to_h.symbolize_keys
  end

  def lines_exceed_stock?
    cart_lines.any? { |product, quantity| quantity > product.stock_quantity }
  end

  # Saves the order, remembers the address on the customer, and reduces stock.
  def place_order(order)
    Order.transaction do
      order.save!
      current_customer.update!(street_address: order.shipping_street, city: order.shipping_city,
                               postal_code: order.shipping_postal_code, province: order.province)
      order.order_items.each do |item|
        Product.where(id: item.product_id).update_all([ "stock_quantity = stock_quantity - ?", item.quantity ])
      end
    end
    save_cart({})
    true
  rescue ActiveRecord::RecordInvalid
    false
  end
end
