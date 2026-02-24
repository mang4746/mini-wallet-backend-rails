class CreateWallets < ActiveRecord::Migration[8.1]
  def change
    create_table :wallets do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.references :currency, null: false, foreign_key: { on_delete: :restrict }

      t.decimal :balance,
                precision: 20,
                scale: 8,
                null: false,
                default: 0

      t.timestamps
    end

    add_index :wallets, [:user_id, :currency_id], unique: true

    add_check_constraint :wallets,
      "balance >= 0",
      name: "wallet_balance_non_negative"
  end

end
