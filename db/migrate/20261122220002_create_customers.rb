class CreateCustomers < ActiveRecord::Migration[7.1]
  def change
    create_table :customers do |t|
      t.string :email, null: false, default: ""
      t.string :encrypted_password, null: false, default: ""
      t.datetime :remember_created_at
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :phone
      t.string :street_address, null: false
      t.string :city, null: false
      t.string :postal_code, null: false
      t.references :province, null: false, foreign_key: true
      t.timestamps
    end
    add_index :customers, :email, unique: true
  end
end
