module Exchange
  class ConfirmExchange
    def initialize(user:, exchange_id:)
      @user = user
      @exchange = user.currency_exchanges.find(exchange_id)
    end

    def call
      return failure("Exchange no está en estado pending") unless @exchange.pending?

      ActiveRecord::Base.transaction do
        from_wallet = @exchange.from_wallet
        to_wallet = @exchange.to_wallet

        return failure("Saldo insuficiente") if from_wallet.balance < @exchange.amount_from

        from_wallet.update!(balance: from_wallet.balance - @exchange.amount_from)
        to_wallet.update!(balance: to_wallet.balance + @exchange.amount_to)

        @exchange.update!(status: :completed)
      end

      success("Exchange completado", @exchange)
    rescue => e
      failure(e.message)
    end

    private

    def success(message, data)
      OpenStruct.new(success?: true, message: message, data: data)
    end

    def failure(error)
      OpenStruct.new(success?: false, error: error)
    end
  end
end