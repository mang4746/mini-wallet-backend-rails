module Exchange
  class ExchangesController < ApplicationController

    # POST /exchange/exchanges
    def create
      result = ::Exchange::CreateExchange.new(
        user: current_user,
        params: exchange_params
      ).call

      if result.success?
        render_response(
          HttpResponse.success(
            message: "Exchange creado en estado pending",
            data: Exchange::CurrencyExchangeSerializer.new(result.data).as_json,
            status: :created
          ),
          :created
        )
      else
        render_response(
          HttpResponse.error(
            message: result.error,
            status: :unprocessable_entity
          ),
          :unprocessable_entity
        )
      end
    end

    # PATCH /exchange/exchanges/:id/confirm
    def confirm
      result = ::Exchange::ConfirmExchange.new(
        user: current_user,
        exchange_id: params[:id]
      ).call

      handle_result(result)
    end

    # PATCH /exchange/exchanges/:id/reject
    def reject
      result = ::Exchange::RejectExchange.new(
        user: current_user,
        exchange_id: params[:id]
      ).call

      handle_result(result)
    end

    private

    def exchange_params
      params.require(:exchange)
            .permit(:from_wallet_id, :to_wallet_id, :amount)
    end

    def handle_result(result)
      if result.success?
        render_response(
          HttpResponse.success(
            message: result.message,
            data: result.data,
            status: :ok
          ),
          :ok
        )
      else
        render_response(
          HttpResponse.error(
            message: result.error,
            status: :unprocessable_entity
          ),
          :unprocessable_entity
        )
      end
    end
  end
end