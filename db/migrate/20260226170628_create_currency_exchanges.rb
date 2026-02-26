class CreateCurrencyExchanges < ActiveRecord::Migration[8.1]
  def change
    create_table :currency_exchanges do |t|
      t.references :user, null: false, foreign_key: true
      t.references :from_wallet, null: false, foreign_key: { to_table: :wallets }
      t.references :to_wallet, null: false, foreign_key: { to_table: :wallets }

      t.decimal :amount_from, precision: 30, scale: 10, null: false
      t.decimal :amount_to, precision: 30, scale: 10, null: false
      t.decimal :rate, precision: 30, scale: 10, null: false

      t.integer :status, default: 0, null: false

      t.timestamps
    end

    add_index :currency_exchanges, :status
  end
end
