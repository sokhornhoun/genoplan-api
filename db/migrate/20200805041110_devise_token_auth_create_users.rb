class DeviseTokenAuthCreateUsers < ActiveRecord::Migration[6.0]
  def change
    
    create_table(:users) do |t|
      ## Required
      t.string :provider, :null => false, :default => "email"
      t.string :uid, :null => false, :default => ""

      ## Database authenticatable
      t.string :encrypted_password, :null => false, :default => ""

      ## Recoverable
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at
      t.boolean  :allow_password_change, :default => false

      ## Rememberable
      t.datetime :remember_created_at

      ## Confirmable
      t.string   :confirmation_token
      t.datetime :confirmed_at
      t.datetime :confirmation_sent_at
      t.string   :unconfirmed_email # Only if using reconfirmable

      ## Lockable
      # t.integer  :failed_attempts, :default => 0, :null => false # Only if lock strategy is :failed_attempts
      # t.string   :unlock_token # Only if unlock strategy is :email or :both
      # t.datetime :locked_at

      ## Trackable
      t.integer  :sign_in_count, default: 0, null: false
      t.datetime :current_sign_in_at
      t.datetime :last_sign_in_at
      t.string   :current_sign_in_ip
      t.string   :last_sign_in_ip

      ## User Info
      t.string :email
      t.string :first_name_kanji, null: false, limit: 32
      t.string :last_name_kanji, null: false, limit: 32
      t.string :first_name_kana, null: false, limit: 32
      t.string :last_name_kana, null: false, limit: 32
      # Address info
      t.string :post_code, null: false, limit: 7
      t.string :prefecture, null: false
      t.string :city_town, null: false
      t.string :address, default: '', null: false  
      # Phone number
      t.string :phone, limit: 32
      t.string :country_code, limit: 8
      # Stripe
      t.string :stripe_customer_id
      # Merchant ID
      t.string :merchant_id, limit: 16
      t.datetime :upgrated_to_merchant_at
      # point status
      t.integer :referral_status

      # loyalty points
      t.integer :loyalty_points_balance, default: 0, unsigned: true

      ## Tokens
      t.text :tokens

      t.integer :discarded_at_unique, null: false, default: 0, unsigned: true
      t.datetime :discarded_at
      t.timestamps
    end

    add_index :users, :discarded_at
    add_index :users, [:email, :discarded_at_unique], unique: true
    add_index :users, [:uid, :provider, :discarded_at_unique], unique: true
    add_index :users, [:reset_password_token, :discarded_at_unique], unique: true
    add_index :users, [:confirmation_token, :discarded_at_unique],   unique: true
    add_index :users, [:merchant_id, :discarded_at_unique],   unique: true
    add_index :users, :stripe_customer_id
    # add_index :users, :unlock_token,       unique: true
  end
end
