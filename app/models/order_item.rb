# Join model between orders and products. Stores quantity and the unit price paid at the time.
class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def line_total
    unit_price * quantity
  end
end
