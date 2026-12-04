class Product < ApplicationRecord
  UNITS = %w[kg lb each pack box].freeze
  IMAGE_TYPES = %w[image/jpeg image/png image/webp image/gif].freeze

  belongs_to :category
  has_many :product_tags, dependent: :destroy
  has_many :tags, through: :product_tags
  has_many :order_items, dependent: :restrict_with_error

  has_one_attached :image do |attachable|
    attachable.variant :thumb, resize_to_fill: [ 400, 400 ]
    attachable.variant :large, resize_to_limit: [ 900, 900 ]
  end

  validates :name, presence: true, length: { in: 2..120 }
  validates :description, presence: true, length: { minimum: 10, maximum: 2000 }
  validates :price, presence: true, numericality: { greater_than: 0, less_than: 10_000 }
  validates :sale_price, numericality: { greater_than: 0 }, allow_nil: true
  validates :sale_price, presence: true, if: :on_sale?
  validates :unit, presence: true, inclusion: { in: UNITS }
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :on_sale, :active, inclusion: { in: [ true, false ] }
  validate :sale_price_is_lower_than_price
  validate :availability_dates_in_order
  validate :image_is_an_image

  scope :active, -> { where(active: true) }
  scope :on_sale, -> { where(on_sale: true) }
  # "New" = added within the last 3 days.
  scope :new_arrivals, -> { where(created_at: 3.days.ago..) }
  # "Recently updated" = updated within 3 days but NOT new, so the two lists never overlap.
  scope :recently_updated, -> { where(updated_at: 3.days.ago..).where(created_at: ...3.days.ago) }
  scope :matching, lambda { |keyword|
    if keyword.present?
      pattern = "%#{sanitize_sql_like(keyword.strip.downcase)}%"
      where("LOWER(products.name) LIKE :p OR LOWER(products.description) LIKE :p", p: pattern)
    else
      all
    end
  }

  # The price a customer pays right now.
  def current_price
    on_sale? && sale_price.present? ? sale_price : price
  end

  private

  def sale_price_is_lower_than_price
    return if sale_price.blank? || price.blank?

    errors.add(:sale_price, "must be lower than the regular price") if sale_price >= price
  end

  def availability_dates_in_order
    return if available_from.blank? || available_until.blank?

    errors.add(:available_until, "must be on or after the start date") if available_until < available_from
  end

  def image_is_an_image
    return unless image.attached?

    errors.add(:image, "must be a JPEG, PNG, WebP or GIF") unless IMAGE_TYPES.include?(image.content_type)
    errors.add(:image, "must be smaller than 5 MB") if image.byte_size > 5.megabytes
  end
end
