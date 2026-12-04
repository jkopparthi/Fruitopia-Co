ActiveAdmin.register Product do
  permit_params :category_id, :name, :description, :price, :sale_price, :unit, :stock_quantity,
                :on_sale, :active, :available_from, :available_until, :image, tag_ids: []

  includes :category, image_attachment: :blob

  filter :name
  filter :category
  filter :on_sale
  filter :active
  filter :created_at

  index do
    selectable_column
    id_column
    column(:image) { |product| product.image.attached? ? image_tag(product.image.variant(:thumb), height: 40) : "-" }
    column :name
    column :category
    column(:price) { |product| number_to_currency(product.price) }
    column :on_sale
    column :stock_quantity
    column :active
    actions
  end

  show do
    attributes_table do
      row(:image) { |product| product.image.attached? ? image_tag(product.image.variant(:large), width: 240) : "No image" }
      row :name
      row :category
      row :description
      row(:price) { |product| number_to_currency(product.price) }
      row(:sale_price) { |product| product.sale_price ? number_to_currency(product.sale_price) : "-" }
      row :unit
      row :stock_quantity
      row :on_sale
      row :active
      row :available_from
      row :available_until
      row(:tags) { |product| product.tags.map(&:name).join(", ") }
      row :created_at
      row :updated_at
    end
  end

  form do |f|
    f.semantic_errors
    f.inputs "Product details" do
      f.input :category
      f.input :name
      f.input :description, as: :text, input_html: { rows: 5 }
      f.input :price, min: 0.01, max: 9999.99, step: 0.01
      f.input :unit, as: :select, collection: Product::UNITS, include_blank: false
      f.input :stock_quantity
      f.input :on_sale
      f.input :sale_price, min: 0.01, step: 0.01, hint: "Required when On sale is ticked."
      f.input :active
      f.input :available_from, as: :datepicker
      f.input :available_until, as: :datepicker
    end
    f.inputs "Image" do
      f.input :image, as: :file, hint: (f.object.image.attached? ? image_tag(f.object.image.variant(:thumb), height: 80) : "No image yet")
    end
    # Many-to-many: tick tags here without ever touching the product_tags join table directly.
    f.inputs "Tags" do
      f.input :tags, as: :check_boxes
    end
    f.actions
  end
end
