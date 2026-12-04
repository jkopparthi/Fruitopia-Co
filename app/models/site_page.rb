# Editable static pages such as About Us and Contact (edited in ActiveAdmin).
class SitePage < ApplicationRecord
  validates :title, presence: true, length: { maximum: 100 }
  validates :slug, presence: true, length: { maximum: 60 }, uniqueness: true,
                   format: { with: /\A[a-z0-9-]+\z/, message: "may only contain lowercase letters, numbers and dashes" }
  validates :content, presence: true
end
