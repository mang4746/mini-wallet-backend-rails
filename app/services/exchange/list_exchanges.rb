module Exchange
  class ListExchanges

    def initialize(user:, params:)
      @user      = user
      @page      = sanitize_page(params[:page])
      @per_page  = sanitize_per_page(params[:per_page])
      @status    = params[:status]
    end

    def call
      exchanges = base_query
      exchanges = filter_by_status(exchanges)
      exchanges = order_query(exchanges)
      paginated = paginate(exchanges)

      ServiceResult.new(
        success: true,
        data: paginated
      )

    end

    private

    attr_reader :user, :page, :per_page, :status

    def base_query
      user.currency_exchanges.includes(:from_wallet, :to_wallet)
    end

    def filter_by_status(scope)
      return scope unless status.present?

      unless CurrencyExchange.statuses.keys.include?(status)
        return scope.none
      end

      scope.where(status: status)
    end

    def order_query(scope)
      scope.order(created_at: :desc)
    end

    def paginate(scope)
      scope.page(page).per(per_page)
    end

    def sanitize_page(value)
      value.to_i.positive? ? value.to_i : PaginationConfig::DEFAULT_PAGE
    end

    def sanitize_per_page(value)
      per = value.to_i
      return PaginationConfig::DEFAULT_PER_PAGE if per <= 0
      return PaginationConfig::MAX_PER_PAGE if per > PaginationConfig::MAX_PER_PAGE

      per
    end
  end
end