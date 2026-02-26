require 'net/http'
require 'json'

module Pricing
  class PriceProvider
    API_URL = ENV.fetch("PRICING_API_URL")

    def self.fetch_rate(from_code:, to_code:)
      response = Net::HTTP.get(URI(API_URL))
      data = JSON.parse(response)

      from_key = from_code.downcase
      to_key = to_code.downcase

      pair_key_buy = "#{to_key}_buy"
      pair_key_sell = "#{to_key}_sell"

      raise "Par no soportado" unless data[from_key]

      # Si usuario está convirtiendo FROM → TO
      # estamos "vendiendo" FROM para obtener TO
      rate_string = data[from_key][pair_key_sell]

      raise "Tasa no encontrada" unless rate_string

      BigDecimal(rate_string)
    end
  end
end