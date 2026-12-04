class Customer < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable

  belongs_to :province
  has_many :orders, dependent: :restrict_with_error

  before_validation :normalize_postal_code

  validates :first_name, :last_name, presence: true, length: { maximum: 50 }
  validates :phone, format: { with: /\A[\d\s\-+().]{7,20}\z/, message: "is not a valid phone number" }, allow_blank: true
  validates :street_address, presence: true, length: { maximum: 120 }
  validates :city, presence: true, length: { maximum: 60 }
  validates :postal_code, presence: true, format: { with: POSTAL_FORMAT, message: "must look like R3C 1A1" }

  def full_name
    "#{first_name} #{last_name}"
  end

  def display_name
    "#{full_name} (#{email})"
  end

  private

  def normalize_postal_code
    self.postal_code = postal_code.to_s.upcase.strip
  end
end
