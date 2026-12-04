class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description, null: false
      t.decimal :price, precision: 10, scale: 2, null: false
      t.decimal :sale_price, precision: 10, scale: 2
      t.string :unit, null: false, default: "each"
      t.integer :stock_quantity, null: false, default: 0
      t.boolean :on_sale, null: false, default: false
      t.boolean :active, null: false, default: true
      t.date :available_from
      t.date :available_until
      t.timestamps
    end
    add_index :products, :name
  end
end
