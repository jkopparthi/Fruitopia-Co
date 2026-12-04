class Tag < ApplicationRecord
  has_many :product_tags, dependent: :destroy
  has_many :products, through: :product_tags

  validates :name, presence: true, length: { maximum: 40 }, uniqueness: { case_sensitive: false }
end
