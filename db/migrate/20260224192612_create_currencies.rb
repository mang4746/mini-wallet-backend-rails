class CreateCurrencies < ActiveRecord::Migration[8.1]
  def change
    create_table :currencies do |t|
      t.string  :code, null: false, limit: 10
      t.string  :name, null: false, limit: 50
      t.string  :currency_type, null: false, limit: 10
      t.integer :precision, null: false, default: 2
      t.timestamps
    end

    add_index :currencies, :code, unique: true
    add_check_constraint :currencies,
      "currency_type IN ('FIAT','CRYPTO')",
      name: "currency_type_check"
  end
end
