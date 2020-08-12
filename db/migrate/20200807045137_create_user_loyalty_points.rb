class CreateUserLoyaltyPoints < ActiveRecord::Migration[6.0]
  def change
    create_table :user_loyalty_points do |t|
      t.belongs_to :user, foreign_key: true, null: false
      t.belongs_to :order, foreign_key: true, null: false
      t.integer :loyalty_points, default: 0, null: false
      t.integer :balance, default: 0, null: false, unsigned: true
      t.boolean :is_awarded, default: false

      t.datetime :discarded_at
      t.timestamps
    end

    add_index :user_loyalty_points, :discarded_at
  end
end
