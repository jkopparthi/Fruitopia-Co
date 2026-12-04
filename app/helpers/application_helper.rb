module ApplicationHelper
  FLASH_CLASSES = {
    "notice" => "success", "success" => "success", "alert" => "danger",
    "error" => "danger", "warning" => "warning", "info" => "info"
  }.freeze

  def flash_class(type)
    "alert-#{FLASH_CLASSES.fetch(type.to_s, 'info')}"
  end

  def nav_categories
    @nav_categories ||= Category.order(:name).to_a
  end

  # Location-based breadcrumbs: pass [[label, path], ...]; the last crumb is the current page.
  def set_breadcrumbs(crumbs)
    content_for :breadcrumbs, render("shared/breadcrumbs", crumbs: crumbs)
  end

  # Returns the product image, or nothing when the product has no image yet.
  def product_image(product, variant = :thumb, css_class: "object-fit-cover")
    return unless product.image.attached?

    image_tag product.image.variant(variant), alt: product.name, class: css_class
  end

  def percent(rate)
    number_to_percentage(rate * 100, precision: 3, strip_insignificant_zeros: true)
  end
end
