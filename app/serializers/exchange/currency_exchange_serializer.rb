module Exchange
  class CurrencyExchangeSerializer
    def initialize(exchange)
      @exchange = exchange
    end

    def as_json(*)
      {
        id: @exchange.id,
        amount_from: @exchange.amount_from,
        amount_to: @exchange.amount_to,
        rate: @exchange.rate,
        status: @exchange.status,
        created_at: @exchange.created_at,
        updated_at: @exchange.updated_at,
        from_wallet: wallet_json(@exchange.from_wallet),
        to_wallet: wallet_json(@exchange.to_wallet)
      }
    end

    private

    def wallet_json(wallet)
      {
        id: wallet.id,
        balance: wallet.balance,
        currency: {
          id: wallet.currency.id,
          code: wallet.currency.code,
          name: wallet.currency.name,
          currency_type: wallet.currency.currency_type,
          precision: wallet.currency.precision
        }
      }
    end
  end
end