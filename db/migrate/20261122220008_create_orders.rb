class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.references :province, null: false, foreign_key: true
      t.string :status, null: false, default: "new"
      t.string :shipping_street, null: false
      t.string :shipping_city, null: false
      t.string :shipping_postal_code, null: false
      # Tax rates are copied from the province at checkout so later rate changes never alter this order.
      t.decimal :gst_rate, precision: 5, scale: 4, null: false, default: 0
      t.decimal :pst_rate, precision: 5, scale: 4, null: false, default: 0
      t.decimal :hst_rate, precision: 5, scale: 4, null: false, default: 0
      t.decimal :subtotal, precision: 10, scale: 2, null: false, default: 0
      t.decimal :gst_amount, precision: 10, scale: 2, null: false, default: 0
      t.decimal :pst_amount, precision: 10, scale: 2, null: false, default: 0
      t.decimal :hst_amount, precision: 10, scale: 2, null: false, default: 0
      t.decimal :total, precision: 10, scale: 2, null: false, default: 0
      t.string :payment_reference
      t.timestamps
    end
    add_index :orders, :status
  end
end
