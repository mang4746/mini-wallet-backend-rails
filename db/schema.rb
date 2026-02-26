# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_24_201319) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "currencies", force: :cascade do |t|
    t.string "code", limit: 10, null: false
    t.datetime "created_at", null: false
    t.string "currency_type", limit: 10, null: false
    t.string "name", limit: 50, null: false
    t.integer "precision", default: 2, null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_currencies_on_code", unique: true
    t.check_constraint "currency_type::text = ANY (ARRAY['FIAT'::character varying::text, 'CRYPTO'::character varying::text])", name: "currency_type_check"
  end

  create_table "currency_exchanges", force: :cascade do |t|
    t.decimal "amount_from", precision: 20, scale: 8, null: false
    t.decimal "amount_to", precision: 20, scale: 8, null: false
    t.datetime "created_at", null: false
    t.decimal "exchange_rate", precision: 20, scale: 8, null: false
    t.bigint "from_currency_id", null: false
    t.string "status", limit: 20, default: "PENDING", null: false
    t.bigint "to_currency_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["created_at"], name: "index_currency_exchanges_on_created_at"
    t.index ["from_currency_id"], name: "index_currency_exchanges_on_from_currency_id"
    t.index ["status"], name: "index_currency_exchanges_on_status"
    t.index ["to_currency_id"], name: "index_currency_exchanges_on_to_currency_id"
    t.index ["user_id"], name: "index_currency_exchanges_on_user_id"
    t.check_constraint "amount_from > 0::numeric AND amount_to > 0::numeric", name: "amount_positive_check"
    t.check_constraint "status::text = ANY (ARRAY['PENDING'::character varying::text, 'COMPLETED'::character varying::text, 'REJECTED'::character varying::text])", name: "transaction_status_check"
  end

  create_table "users", force: :cascade do |t|
    t.date "birth_date", null: false
    t.datetime "created_at", null: false
    t.string "email", limit: 255, null: false
    t.string "first_name", limit: 100, null: false
    t.string "last_name", limit: 100, null: false
    t.string "password_digest", limit: 255, null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.string "username", limit: 50, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "wallets", force: :cascade do |t|
    t.decimal "balance", precision: 20, scale: 8, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.bigint "currency_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["currency_id"], name: "index_wallets_on_currency_id"
    t.index ["user_id", "currency_id"], name: "index_wallets_on_user_id_and_currency_id", unique: true
    t.index ["user_id"], name: "index_wallets_on_user_id"
    t.check_constraint "balance >= 0::numeric", name: "wallet_balance_non_negative"
  end

  add_foreign_key "currency_exchanges", "currencies", column: "from_currency_id"
  add_foreign_key "currency_exchanges", "currencies", column: "to_currency_id"
  add_foreign_key "currency_exchanges", "users", on_delete: :cascade
  add_foreign_key "wallets", "currencies", on_delete: :restrict
  add_foreign_key "wallets", "users", on_delete: :cascade
end
