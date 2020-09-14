class CreateUserShipAddresses < ActiveRecord::Migration[6.0]
  def change
    create_table :user_ship_addresses do |t|
      t.belongs_to :user, foreign_key: true, null: false
      t.string :first_name_kanji, null: false, limit: 32
      t.string :last_name_kanji, null: false, limit: 32
      # Address info
      t.string :post_code, null: false, limit: 8
      t.string :prefecture, null: false
      t.string :city_town, null: false
      t.string :address, default: '', null: false  
      # Phone number
      t.string :phone, limit: 32
      # 次回のためのブックマック
      t.boolean :is_bookmarked, default: false

      t.datetime :discarded_at
      t.timestamps
    end

    add_index :user_ship_addresses, :discarded_at
  end
end
