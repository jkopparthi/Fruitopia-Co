class Province < ApplicationRecord
  has_many :customers, dependent: :restrict_with_error
  has_many :orders, dependent: :restrict_with_error

  validates :name, presence: true, length: { maximum: 60 }, uniqueness: true
  validates :abbreviation, presence: true, length: { is: 2 }, uniqueness: true
  validates :gst_rate, :pst_rate, :hst_rate,
            presence: true,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1 }
end
