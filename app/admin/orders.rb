ActiveAdmin.register Order do
  permit_params :status
  actions :index, :show, :edit, :update

  includes :customer, :province, order_items: :product

  scope :all, default: true
  Order::STATUSES.each do |status|
    scope(status.to_sym) { |orders| orders.where(status: status) }
  end

  filter :status, as: :select, collection: Order::STATUSES
  filter :created_at

  index do
    selectable_column
    id_column
    column :customer
    column(:status) { |order| status_tag order.status }
    column :province
    column(:subtotal) { |order| number_to_currency(order.subtotal) }
    column(:taxes) { |order| number_to_currency(order.tax_total) }
    column(:total) { |order| number_to_currency(order.total) }
    column :created_at
    actions
  end

  # Change the status of orders: new -> paid -> shipped.
  batch_action :mark_paid do |ids|
    batch_action_collection.find(ids).each { |order| order.update!(status: "paid") }
    redirect_to collection_path, notice: "Marked #{ids.size} order(s) as paid."
  end

  batch_action :mark_shipped do |ids|
    batch_action_collection.find(ids).each { |order| order.update!(status: "shipped") }
    redirect_to collection_path, notice: "Marked #{ids.size} order(s) as shipped."
  end

  member_action :mark_shipped, method: :put do
    resource.update!(status: "shipped")
    redirect_to resource_path, notice: "Order marked as shipped."
  end

  action_item :mark_shipped, only: :show do
    link_to "Mark as shipped", mark_shipped_admin_order_path(resource), method: :put
  end

  show do
    attributes_table do
      row :id
      row :customer
      row(:status) { |order| status_tag order.status }
      row(:shipping_address) { |order| "#{order.shipping_street}, #{order.shipping_city}, #{order.province.abbreviation} #{order.shipping_postal_code}" }
      row :payment_reference
      row :created_at
    end

    panel "Items ordered" do
      table_for resource.order_items do
        column("Product") { |item| item.product.name }
        column("Quantity", &:quantity)
        column("Unit price (at purchase)") { |item| number_to_currency(item.unit_price) }
        column("Line total") { |item| number_to_currency(item.line_total) }
      end
    end

    panel "Totals" do
      attributes_table_for resource do
        row(:subtotal) { |order| number_to_currency(order.subtotal) }
        row(:gst) { |order| "#{number_to_currency(order.gst_amount)} (#{percent(order.gst_rate)})" }
        row(:pst) { |order| "#{number_to_currency(order.pst_amount)} (#{percent(order.pst_rate)})" }
        row(:hst) { |order| "#{number_to_currency(order.hst_amount)} (#{percent(order.hst_rate)})" }
        row(:total) { |order| number_to_currency(order.total) }
      end
    end
  end

  form do |f|
    f.semantic_errors
    f.inputs "Order ##{f.object.id}" do
      f.input :status, as: :select, collection: Order::STATUSES, include_blank: false
    end
    f.actions
  end
end
