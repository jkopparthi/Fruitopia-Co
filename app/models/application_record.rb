class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # Canadian postal code, e.g. R3C 1A1
  POSTAL_FORMAT = /\A[ABCEGHJ-NPRSTVXY]\d[ABCEGHJ-NPRSTV-Z][ -]?\d[ABCEGHJ-NPRSTV-Z]\d\z/i

  # Ransack (used by ActiveAdmin filters) requires models to whitelist searchable fields.
  def self.ransackable_attributes(_auth_object = nil)
    column_names
  end

  def self.ransackable_associations(_auth_object = nil)
    reflect_on_all_associations.map { |association| association.name.to_s }
  end
end
