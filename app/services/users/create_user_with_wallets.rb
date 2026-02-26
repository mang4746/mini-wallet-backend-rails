module Users
  class CreateUserWithWallets
    REQUIRED_CODES = %w[USD CLP BTC USDC USDT].freeze

    def self.call(params)
      new(params).call
    end

    def initialize(params)
      @params = params
    end

    def call
      ActiveRecord::Base.transaction do
        user = User.create!(@params)

        create_wallets_for(user)

        user
      end
    rescue ActiveRecord::RecordInvalid => e
      raise e
    end

    private

    def create_wallets_for(user)
      currencies = Currency.where(code: REQUIRED_CODES)

      currencies.find_each do |currency|
        Wallet.create!(
          user: user,
          currency: currency,
          balance: 0
        )
      end
    end
  end
end