class JsonWebToken
  SECRET_KEY = ENV['JWT_SECRET']

  def self.encode(payload)
    payload[:exp] = expiration_time.to_i
    JWT.encode(payload, SECRET_KEY)
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY)[0]
    HashWithIndifferentAccess.new(decoded)
  end

  private

  def self.expiration_time
    value = ENV['JWT_EXPIRATION'] || "24h"

    number = value.to_i
    unit = value[-1]

    case unit
    when 'h'
      number.hours.from_now
    when 'd'
      number.days.from_now
    when 'm'
      number.months.from_now
    when 'y'
      number.years.from_now
    else
      number.hours.from_now
    end
  end
end