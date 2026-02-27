class IncreaseRatePrecisionInCurrencyExchanges < ActiveRecord::Migration[8.1]
  def change
    change_column :currency_exchanges,
                  :rate,
                  :decimal,
                  precision: 36,
                  scale: 18
  end
end
