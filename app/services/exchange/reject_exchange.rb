module Exchange
  class RejectExchange
    def initialize(user:, exchange_id:)
      @user = user
      @exchange = user.currency_exchanges.find(exchange_id)
    end

    def call
      return failure("Solo exchanges pending pueden cancelarse") unless @exchange.pending?

      @exchange.update!(status: :rejected)

      success("Exchange cancelado", @exchange)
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