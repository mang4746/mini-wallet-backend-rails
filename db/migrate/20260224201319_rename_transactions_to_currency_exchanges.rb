class RenameTransactionsToCurrencyExchanges < ActiveRecord::Migration[8.1]
  def change
    rename_table :transactions, :currency_exchanges
  end
end
