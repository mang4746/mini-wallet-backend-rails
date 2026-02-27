class WalletsController < ApplicationController
  
  # Listado de wallets del usuario
  def index
    wallets = current_user.wallets.includes(:currency)

    # Filtro opcional por tipo
    if params[:currency_type].present?
      unless Currency.currency_types.keys.include?(params[:currency_type])
        return render_response(
          HttpResponse.error(
            message: "Tipo de moneda inválido",
            status: :bad_request
          ),
          :bad_request
        )
      end

      wallets = wallets.joins(:currency)
                       .where(currencies: { currency_type: params[:currency_type] })
    end

    wallets = wallets.joins(:currency)
                   .order("currencies.currency_type DESC, currencies.code ASC")

    data = wallets.map do |wallet|
      {
        id: wallet.id,
        balance: wallet.balance.to_s,
        currency: {
          id: wallet.currency.id,
          code: wallet.currency.code,
          name: wallet.currency.name,
          currency_type: wallet.currency.currency_type,
          precision: wallet.currency.precision
        }
      }
    end

    render_response(
      HttpResponse.success(
        message: "Listado de wallets",
        data: data,
        status: :ok
      ),
      :ok
    )
  end


  # Mostrar wallet
  def show
    wallet = current_user.wallets
                         .includes(:currency)
                         .find_by(id: params[:id])

    unless wallet
      return render_response(
        HttpResponse.error(
          message: "Wallet no encontrada",
          status: :not_found
        ),
        :not_found
      )
    end

    data = {
      id: wallet.id,
      balance: wallet.balance.to_s,
      currency: {
        id: wallet.currency.id,
        code: wallet.currency.code,
        name: wallet.currency.name,
        currency_type: wallet.currency.currency_type,
        precision: wallet.currency.precision
      },
      created_at: wallet.created_at,
      updated_at: wallet.updated_at
    }

    render_response(
      HttpResponse.success(
        message: "Wallet encontrada",
        data: data,
        status: :ok
      ),
      :ok
    )
  end

end
