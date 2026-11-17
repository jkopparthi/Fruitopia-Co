ActiveAdmin.register Tag do
  permit_params :name

  filter :name

  index do
    selectable_column
    id_column
    column :name
    column("Products") { |tag| tag.products.count }
    actions
  end
end
