class CreateLineItems < ActiveRecord::Migration[6.0]
  def change
    create_table :line_items do |t|
      t.belongs_to :order, foreign_key: true, null: false
      t.belongs_to :product, foreign_key: true, null: false
      t.integer :quantity, null: false, unsigned: true
      t.decimal :price, precision: 12, scale: 2, default: 0
      t.decimal :promotion, precision: 12, scale: 2, default: 0
      t.decimal :tax, precision: 12, scale: 2, default: 0

      t.datetime :discarded_at
      t.timestamps
    end

    add_index :line_items, :discarded_at
  end
end
