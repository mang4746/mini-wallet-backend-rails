class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }

      t.references :from_currency, null: false,
                   foreign_key: { to_table: :currencies }

      t.references :to_currency, null: false,
                   foreign_key: { to_table: :currencies }

      t.decimal :amount_from,
                precision: 20,
                scale: 8,
                null: false

      t.decimal :amount_to,
                precision: 20,
                scale: 8,
                null: false

      t.decimal :exchange_rate,
                precision: 20,
                scale: 8,
                null: false

      t.string :status,
               null: false,
               default: 'PENDING',
               limit: 20

      t.timestamps
    end

    add_check_constraint :transactions,
      "status IN ('PENDING','COMPLETED','REJECTED')",
      name: "transaction_status_check"

    add_check_constraint :transactions,
      "amount_from > 0 AND amount_to > 0",
      name: "amount_positive_check"

    add_index :transactions, :status
    add_index :transactions, :created_at
  end
end
