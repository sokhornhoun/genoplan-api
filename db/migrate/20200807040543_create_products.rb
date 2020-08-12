class CreateProducts < ActiveRecord::Migration[6.0]
  def change
    create_table :products do |t|
      t.string :name, default: '', null: false
      t.text :description
      t.decimal :price, precision: 12, scale: 2, default: 0
      t.boolean :promotionable, default: true
      t.boolean :point_usable, default: true

      t.datetime :discarded_at
      t.timestamps
    end

    add_index :products, :name
    add_index :products, :discarded_at
  end
end
