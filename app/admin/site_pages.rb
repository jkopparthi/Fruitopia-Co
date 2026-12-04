# Edit the About Us and Contact pages from a web form in the admin area.
ActiveAdmin.register SitePage do
  menu label: "Pages"
  permit_params :title, :slug, :content

  filter :title
  filter :slug

  index do
    selectable_column
    id_column
    column :title
    column :slug
    column :updated_at
    actions
  end

  show do
    attributes_table do
      row :title
      row(:slug) { |page| link_to page.slug, page_path(page.slug) }
      row(:content) { |page| simple_format(page.content) }
      row :updated_at
    end
  end

  form do |f|
    f.semantic_errors
    f.inputs do
      f.input :title
      f.input :slug, hint: "Used in the web address, e.g. about-us or contact"
      f.input :content, as: :text, input_html: { rows: 15 }
    end
    f.actions
  end
end
