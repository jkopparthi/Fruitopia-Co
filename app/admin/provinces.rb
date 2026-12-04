# Change provincial tax rates here. Rates are fractions: 0.05 = 5%.
ActiveAdmin.register Province do
  permit_params :name, :abbreviation, :gst_rate, :pst_rate, :hst_rate
  actions :index, :show, :edit, :update

  filter :name

  index do
    id_column
    column :name
    column :abbreviation
    column(:gst_rate) { |province| percent(province.gst_rate) }
    column(:pst_rate) { |province| percent(province.pst_rate) }
    column(:hst_rate) { |province| percent(province.hst_rate) }
    actions
  end

  form do |f|
    f.semantic_errors
    f.inputs do
      f.input :name
      f.input :abbreviation
      f.input :gst_rate, hint: "0.05 means 5%"
      f.input :pst_rate
      f.input :hst_rate
    end
    f.actions
  end
end
