class CreateOrders < ActiveRecord::Migration[6.0]
  def change
    create_table :orders do |t|
      t.belongs_to :user, foreign_key: true, null: false
      t.belongs_to :user_ship_address, foreign_key: true, null: false
      t.string :number, limit: 32, null: false
      t.string :email
      t.decimal :sub_total, precision: 12, scale: 2, default: 0
      t.decimal :promotion_total, precision: 12, scale: 2, default: 0
      t.decimal :point_total, precision: 12, scale: 2, default: 0
      t.decimal :tax_total, precision: 12, scale: 2, default: 0
      t.decimal :shipment_total, precision: 12, scale: 2, default: 0
      t.decimal :total, precision: 12, scale: 2, default: 0
      t.integer :payment_state, default: 0
      t.integer :shipment_type, default: 0
      t.integer :shipment_state
      # Payment Gateways
      t.string :token, default: '', null: false
      t.string :charge_id
      t.string :customer_id
      t.integer :payment_gateway, null: false
      t.string :error_message
      # timestamps
      t.datetime :completed_at
      t.datetime :discarded_at
      t.timestamps
    end

    add_index :orders, :completed_at
    add_index :orders, :discarded_at
    add_index :orders, :number, unique: true
  end
end
