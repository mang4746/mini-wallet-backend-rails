require 'net/http'
require 'json'
require 'bigdecimal'

module Pricing
  class PriceProvider
    API_URL = ENV.fetch("PRICING_API_URL")

    def self.fetch_rate(from_code:, to_code:)
      Rails.logger.info "=== PRICE PROVIDER START ==="
      Rails.logger.info "FROM: #{from_code}"
      Rails.logger.info "TO: #{to_code}"

      data = fetch_data

      from = from_code.downcase
      to   = to_code.downcase

      Rails.logger.info "FROM downcase: #{from}"
      Rails.logger.info "TO downcase: #{to}"
      Rails.logger.info "Available crypto keys: #{data.keys}"

      crypto_keys = data.keys - ["valid_until", "fiat", "days"]

      # CASO 1: crypto -> fiat
      if crypto_keys.include?(from)
        pair_key = "#{to}_buy"
        rate_string = data.dig(from, pair_key)

        Rails.logger.info "CRYPTO -> FIAT"
        Rails.logger.info "Pair key: #{pair_key}"
        Rails.logger.info "Rate string: #{rate_string}"

        raise "Tasa no encontrada" unless rate_string

        # return BigDecimal(rate_string.to_s)
        return BigDecimal("1") / BigDecimal(rate_string.to_s)
      end

      # CASO 2: fiat -> crypto
      if crypto_keys.include?(to)
        pair_key = "#{from}_sell"
        rate_string = data.dig(to, pair_key)

        Rails.logger.info "FIAT -> CRYPTO"
        Rails.logger.info "Pair key: #{pair_key}"
        Rails.logger.info "Rate string: #{rate_string}"

        raise "Tasa no encontrada" unless rate_string

        return BigDecimal(rate_string.to_s)
      end

      raise "Par no soportado"
    end

    private

    def self.fetch_data
      Rails.cache.fetch("pricing_rates", expires_in: 5.minute) do
        Rails.logger.info "Fetching pricing API..."
        response = Net::HTTP.get(URI(API_URL))
        JSON.parse(response)
      end
    end
  end
end