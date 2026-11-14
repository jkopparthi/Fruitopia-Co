class Order < ApplicationRecord
  STATUSES = %w[new paid shipped].freeze

  belongs_to :customer
  belongs_to :province
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  before_validation :normalize_postal_code

  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :shipping_street, presence: true, length: { maximum: 120 }
  validates :shipping_city, presence: true, length: { maximum: 60 }
  validates :shipping_postal_code, presence: true, format: { with: POSTAL_FORMAT, message: "must look like R3C 1A1" }
  validates :gst_rate, :pst_rate, :hst_rate,
            presence: true, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1 }
  validates :subtotal, :gst_amount, :pst_amount, :hst_amount, :total,
            presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :payment_reference, length: { maximum: 100 }, allow_blank: true
  validates :order_items, presence: true

  # Builds (but does not save) an order from cart lines: an array of [product, quantity].
  # Prices and tax rates are COPIED onto the order so later changes never affect it.
  def self.build_for(customer:, province:, shipping:, lines:)
    order = new(customer: customer, province: province, status: "new",
                gst_rate: province.gst_rate, pst_rate: province.pst_rate, hst_rate: province.hst_rate,
                **shipping)
    lines.each do |product, quantity|
      order.order_items.build(product: product, quantity: quantity, unit_price: product.current_price)
    end
    order.calculate_totals
    order
  end

  def calculate_totals
    self.subtotal = order_items.to_a.sum(&:line_total)
    self.gst_amount = (subtotal * gst_rate).round(2)
    self.pst_amount = (subtotal * pst_rate).round(2)
    self.hst_amount = (subtotal * hst_rate).round(2)
    self.total = subtotal + gst_amount + pst_amount + hst_amount
  end

  def tax_total
    gst_amount + pst_amount + hst_amount
  end

  def display_name
    "Order ##{id}"
  end

  private

  def normalize_postal_code
    self.shipping_postal_code = shipping_postal_code.to_s.upcase.strip
  end
end
