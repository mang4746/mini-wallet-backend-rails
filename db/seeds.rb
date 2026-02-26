# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Eliminar registros anteriores
# Currency.delete_all
# Wallet.delete_all
# User.delete_all

# Seed Monedas
Currency.insert_all([
  { code: 'USD', name: 'US Dollar', currency_type: 'FIAT', precision: 2 },
  { code: 'CLP', name: 'Peso Chileno', currency_type: 'FIAT', precision: 0 },
  { code: 'BTC', name: 'Bitcoin', currency_type: 'CRYPTO', precision: 8 },
  { code: 'USDC', name: 'USD Coin', currency_type: 'CRYPTO', precision: 6 },
  { code: 'USDT', name: 'Tether', currency_type: 'CRYPTO', precision: 6 }
])


# Seed Usuarios y Wallets
puts "Seeding usuarios y wallets"
password = "Wallet-2026"
users_data = [
  {
    first_name: "Pepito",
    last_name: "Perez",
    username: "pepito",
    email: "pepito@example.com",
    birth_date: Date.new(1997, 3, 9),
    balances: {
      "USD" => 1500.50,
      "CLP" => 250000,
      "BTC" => 0.015,
      "USDC" => 800.25,
      "USDT" => 500
    }
  },
  {
    first_name: "Maria",
    last_name: "Gonzalez",
    username: "maria",
    email: "maria@example.com",
    birth_date: Date.new(1995, 7, 21),
    balances: {
      "USD" => 320.75,
      "CLP" => 100000,
      "BTC" => 0.005,
      "USDC" => 1200,
      "USDT" => 50
    }
  },
  {
    first_name: "Miguel",
    last_name: "Soto",
    username: "miguel",
    email: "miguel@example.com",
    birth_date: Date.new(2000, 9, 9),
    balances: {
      "USD" => 10000,
      "CLP" => 500000,
      "BTC" => 0.12,
      "USDC" => 0,
      "USDT" => 3000
    }
  }
]

users_data.each do |user_data|
  user = User.create!(
    first_name: user_data[:first_name],
    last_name: user_data[:last_name],
    username: user_data[:username],
    email: user_data[:email],
    birth_date: user_data[:birth_date],
    status: 0,
    password: password,
    password_confirmation: password
  )

  Currency.all.each do |currency|
    Wallet.create!(
      user: user,
      currency: currency,
      balance: user_data[:balances][currency.code] || 0
    )
  end
end
puts "Usuarios y wallets creados exitosamente!"