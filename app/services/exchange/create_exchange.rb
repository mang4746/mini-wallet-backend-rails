require 'ostruct'

module Exchange
  class CreateExchange
    def initialize(user:, params:)
      @user = user
      @from_wallet = user.wallets.find(params[:from_wallet_id])
      @to_wallet = user.wallets.find(params[:to_wallet_id])

      raw_amount = BigDecimal(params[:amount].to_s)
      precision  = @from_wallet.currency.precision
      @amount = raw_amount.round(precision, BigDecimal::ROUND_DOWN)
    end

    def call
      return failure("Monedas origen y destino no pueden ser iguales") if same_wallet?
      return failure("Saldo insuficiente") if insufficient_balance?

      rate = fetch_rate
      amount_to = calculate_amount(rate)

      exchange = CurrencyExchange.create!(
        user: @user,
        from_wallet: @from_wallet,
        to_wallet: @to_wallet,
        amount_from: @amount,
        amount_to: amount_to,
        rate: rate,
        status: :pending
      )

      success(exchange)
    rescue => e
      failure(e.message)
    end

    private

    def same_wallet?
      @from_wallet.id == @to_wallet.id
    end

    def insufficient_balance?
      @from_wallet.balance < @amount
    end

    def fetch_rate
      Pricing::PriceProvider.fetch_rate(
        from_code: @from_wallet.currency.code,
        to_code: @to_wallet.currency.code
      )
    end

    def calculate_amount(rate)
      # (@amount * rate).round(@to_wallet.currency.precision)
      raw_amount = @amount * rate
      precision  = @to_wallet.currency.precision
      raw_amount.round(precision, BigDecimal::ROUND_DOWN)
    end

    def success(data)
      OpenStruct.new(success?: true, data: data)
    end

    def failure(error)
      OpenStruct.new(success?: false, error: error)
    end
  end
end