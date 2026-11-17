ActiveAdmin.register Category do
  permit_params :name, :description

  filter :name

  index do
    selectable_column
    id_column
    column :name
    column :description
    column("Products") { |category| category.products.count }
    actions
  end

  form do |f|
    f.semantic_errors
    f.inputs do
      f.input :name
      f.input :description, as: :text, input_html: { rows: 4 }
    end
    f.actions
  end
end
