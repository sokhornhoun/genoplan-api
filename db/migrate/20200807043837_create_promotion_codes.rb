class CreatePromotionCodes < ActiveRecord::Migration[6.0]
  def change
    create_table :promotion_codes do |t|
      t.belongs_to :user, foreign_key: true, null: false
      t.string :code, limit: 32, null: false
      t.integer :promotion_type, default: 1, null: false
      t.integer :value, default: 0, null: false
      t.integer :count, default: 0, null: false

      t.timestamps
    end

    add_index :promotion_codes, :code, unique: true
  end
end
