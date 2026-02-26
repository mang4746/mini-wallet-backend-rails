class CurrenciesController < ApplicationController

  # Listado de monedas
  def index
    currencies = Currency.all

    if params[:currency_type].present?
      unless Currency.currency_types.keys.include?(params[:currency_type])
        return render_response(
          HttpResponse.error(
            message: "Tipo de moneda inválido",
            errors: nil,
            status: :bad_request
          ),
          :bad_request
        )
      end

      currencies = currencies.where(currency_type: params[:currency_type])
    end

    currencies = currencies.select(:id, :code, :currency_type, :name)

    response = HttpResponse.success(
      message: "Listado de monedas",
      data: currencies,
      status: :ok
    )

    render_response(response, :ok)
  end

  # Mostrar moneda
  def show
    currency = Currency.find_by(id: params[:id])

    unless currency
      return render_response(
        HttpResponse.error(
          message: "Moneda no encontrada",
          errors: nil,
          status: :not_found
        ),
        :not_found
      )
    end

    response = HttpResponse.success(
      message: "Moneda encontrada",
      data: currency,
      status: :ok
    )

    render_response(response, :ok)
  end
end
