# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `rails
# db:schema:load`. When creating a new database, `rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2021_05_10_121956) do

  create_table "active_storage_attachments", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.bigint "byte_size", null: false
    t.string "checksum", null: false
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "delayed_jobs", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.integer "priority", default: 0, null: false
    t.integer "attempts", default: 0, null: false
    t.text "handler", null: false
    t.text "last_error"
    t.datetime "run_at"
    t.datetime "locked_at"
    t.datetime "failed_at"
    t.string "locked_by"
    t.string "queue"
    t.datetime "created_at", precision: 6
    t.datetime "updated_at", precision: 6
    t.string "cron"
    t.index ["priority", "run_at"], name: "delayed_jobs_priority"
  end

  create_table "line_items", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity", null: false, unsigned: true
    t.decimal "price", precision: 12, scale: 2, default: "0.0"
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["discarded_at"], name: "index_line_items_on_discarded_at"
    t.index ["order_id"], name: "index_line_items_on_order_id"
    t.index ["product_id"], name: "index_line_items_on_product_id"
  end

  create_table "media_files", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "attachable_table_type", limit: 50
    t.integer "attachable_table_id"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["attachable_table_id"], name: "index_media_files_on_attachable_table_id"
    t.index ["attachable_table_type"], name: "index_media_files_on_attachable_table_type"
  end

  create_table "orders", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "user_ship_address_id", null: false
    t.string "number", limit: 32, null: false
    t.string "email"
    t.decimal "sub_total", precision: 12, scale: 2, default: "0.0"
    t.decimal "promotion_total", precision: 12, scale: 2, default: "0.0"
    t.decimal "point_total", precision: 12, scale: 2, default: "0.0"
    t.decimal "tax_total", precision: 12, scale: 2, default: "0.0"
    t.decimal "shipment_total", precision: 12, scale: 2, default: "0.0"
    t.decimal "total", precision: 12, scale: 2, default: "0.0"
    t.integer "payment_state", default: 0
    t.integer "shipment_type", default: 0
    t.integer "shipment_state"
    t.string "token", default: "", null: false
    t.string "charge_id"
    t.string "customer_id"
    t.integer "payment_gateway", null: false
    t.string "error_message"
    t.datetime "completed_at"
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "quantity", default: 0
    t.index ["completed_at"], name: "index_orders_on_completed_at"
    t.index ["discarded_at"], name: "index_orders_on_discarded_at"
    t.index ["number"], name: "index_orders_on_number", unique: true
    t.index ["user_id"], name: "index_orders_on_user_id"
    t.index ["user_ship_address_id"], name: "index_orders_on_user_ship_address_id"
  end

  create_table "products", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description"
    t.decimal "price", precision: 12, scale: 2, default: "0.0"
    t.boolean "promotionable", default: true
    t.boolean "point_usable", default: true
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["discarded_at"], name: "index_products_on_discarded_at"
    t.index ["name"], name: "index_products_on_name"
  end

  create_table "promotion_codes", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "code", limit: 32, null: false
    t.integer "promotion_type", default: 1, null: false
    t.integer "value", default: 0, null: false
    t.integer "count", default: 0, null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["code"], name: "index_promotion_codes_on_code", unique: true
    t.index ["user_id"], name: "index_promotion_codes_on_user_id"
  end

  create_table "roles", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "name"
    t.string "resource_type"
    t.bigint "resource_id"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["name"], name: "index_roles_on_name"
    t.index ["resource_type", "resource_id"], name: "index_roles_on_resource_type_and_resource_id"
  end

  create_table "user_loyalty_points", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "order_id", null: false
    t.integer "loyalty_points", default: 0, null: false
    t.integer "awarded_type", default: 1
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["discarded_at"], name: "index_user_loyalty_points_on_discarded_at"
    t.index ["order_id"], name: "index_user_loyalty_points_on_order_id"
    t.index ["user_id"], name: "index_user_loyalty_points_on_user_id"
  end

  create_table "user_ship_addresses", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "first_name_kanji", limit: 32, null: false
    t.string "last_name_kanji", limit: 32, null: false
    t.string "post_code", limit: 8, null: false
    t.string "prefecture", null: false
    t.string "city_town", null: false
    t.string "address", default: "", null: false
    t.string "phone", limit: 32
    t.boolean "is_bookmarked", default: false
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["discarded_at"], name: "index_user_ship_addresses_on_discarded_at"
    t.index ["user_id"], name: "index_user_ship_addresses_on_user_id"
  end

  create_table "users", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.string "provider", default: "email", null: false
    t.string "uid", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.boolean "allow_password_change", default: false
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.string "email"
    t.string "first_name_kanji", limit: 32, null: false
    t.string "last_name_kanji", limit: 32, null: false
    t.string "first_name_kana", limit: 32, null: false
    t.string "last_name_kana", limit: 32, null: false
    t.string "post_code", limit: 8, null: false
    t.string "prefecture", null: false
    t.string "city_town", null: false
    t.string "address", default: "", null: false
    t.string "phone", limit: 32
    t.string "country_code", limit: 8
    t.string "stripe_customer_id"
    t.string "merchant_id", limit: 16
    t.datetime "upgrated_to_merchant_at"
    t.integer "referral_status"
    t.integer "loyalty_points_balance", default: 0, unsigned: true
    t.text "tokens"
    t.integer "discarded_at_unique", default: 0, null: false, unsigned: true
    t.datetime "discarded_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["confirmation_token", "discarded_at_unique"], name: "index_users_on_confirmation_token_and_discarded_at_unique", unique: true
    t.index ["discarded_at"], name: "index_users_on_discarded_at"
    t.index ["email", "discarded_at_unique"], name: "index_users_on_email_and_discarded_at_unique", unique: true
    t.index ["merchant_id", "discarded_at_unique"], name: "index_users_on_merchant_id_and_discarded_at_unique", unique: true
    t.index ["reset_password_token", "discarded_at_unique"], name: "index_users_on_reset_password_token_and_discarded_at_unique", unique: true
    t.index ["stripe_customer_id"], name: "index_users_on_stripe_customer_id"
    t.index ["uid", "provider", "discarded_at_unique"], name: "index_users_on_uid_and_provider_and_discarded_at_unique", unique: true
  end

  create_table "users_roles", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "role_id"
    t.index ["role_id"], name: "index_users_roles_on_role_id"
    t.index ["user_id", "role_id"], name: "index_users_roles_on_user_id_and_role_id"
    t.index ["user_id"], name: "index_users_roles_on_user_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "line_items", "orders"
  add_foreign_key "line_items", "products"
  add_foreign_key "orders", "user_ship_addresses"
  add_foreign_key "orders", "users"
  add_foreign_key "promotion_codes", "users"
  add_foreign_key "user_loyalty_points", "orders"
  add_foreign_key "user_loyalty_points", "users"
  add_foreign_key "user_ship_addresses", "users"
end
