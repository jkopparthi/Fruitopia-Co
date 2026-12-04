# Customers and everything they have ordered, all on one page.
ActiveAdmin.register Customer do
  actions :index, :show

  includes :province

  filter :email
  filter :last_name
  filter :province

  index do
    id_column
    column :full_name
    column :email
    column :province
    column("Orders") { |customer| customer.orders.count }
    actions
  end

  show title: :full_name do
    attributes_table do
      row :full_name
      row :email
      row :phone
      row(:address) { |customer| "#{customer.street_address}, #{customer.city}, #{customer.province.abbreviation} #{customer.postal_code}" }
      row :created_at
    end

    panel "Orders" do
      orders = resource.orders.includes(order_items: :product).order(created_at: :desc)
      if orders.empty?
        para "This customer has not placed any orders."
      else
        orders.each do |order|
          h4 "Order ##{order.id} - #{order.status} - #{order.created_at.to_fs(:long)}"
          table_for order.order_items do
            column("Product") { |item| item.product.name }
            column("Quantity", &:quantity)
            column("Unit price") { |item| number_to_currency(item.unit_price) }
            column("Line total") { |item| number_to_currency(item.line_total) }
          end
          para "Taxes: #{number_to_currency(order.tax_total)}  |  Grand total: #{number_to_currency(order.total)}"
        end
      end
    end
  end
end
