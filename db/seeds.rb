# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed Monedas
Currency.insert_all([
  { code: 'USD', name: 'US Dollar', currency_type: 'FIAT', precision: 2 },
  { code: 'CLP', name: 'Peso Chileno', currency_type: 'FIAT', precision: 0 },
  { code: 'BTC', name: 'Bitcoin', currency_type: 'CRYPTO', precision: 8 },
  { code: 'USDC', name: 'USD Coin', currency_type: 'CRYPTO', precision: 6 },
  { code: 'USDT', name: 'Tether', currency_type: 'CRYPTO', precision: 6 }
])