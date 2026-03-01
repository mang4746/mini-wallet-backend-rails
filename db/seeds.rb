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

# Datos de currency exchanges

puts "Seeding currency exchanges..."

CurrencyExchange.insert_all([
  # ===== USER 2 (maria) =====
  {
    amount_from: 200.0000000000,
    amount_to: 0.1889560000,
    rate: 0.000944782700400000,
    status: 2,
    from_wallet_id: 7,
    to_wallet_id: 9,
    user_id: 2,
    created_at: 10.days.ago,
    updated_at: 10.days.ago
  },
  {
    amount_from: 355.0000000000,
    amount_to: 0.3353970000,
    rate: 0.000944782700400000,
    status: 1,
    from_wallet_id: 7,
    to_wallet_id: 9,
    user_id: 2,
    created_at: 9.days.ago,
    updated_at: 9.days.ago
  },
  {
    amount_from: 100.0000000000,
    amount_to: 0.0014955600,
    rate: 0.000014955632010000,
    status: 0,
    from_wallet_id: 6,
    to_wallet_id: 8,
    user_id: 2,
    created_at: 8.days.ago,
    updated_at: 8.days.ago
  },
  {
    amount_from: 167.0000000000,
    amount_to: 166.4155000000,
    rate: 0.996500000000000000,
    status: 1,
    from_wallet_id: 6,
    to_wallet_id: 10,
    user_id: 2,
    created_at: 7.days.ago,
    updated_at: 7.days.ago
  },

  # ===== USER 1 (pepito) =====
  {
    amount_from: 145.0000000000,
    amount_to: 145.0000000000,
    rate: 1.000000000000000000,
    status: 1,
    from_wallet_id: 1,
    to_wallet_id: 4,
    user_id: 1,
    created_at: 6.days.ago,
    updated_at: 6.days.ago
  },
  {
    amount_from: 12.0000000000,
    amount_to: 9144.0000000000,
    rate: 762.079999660416800000,
    status: 1,
    from_wallet_id: 4,
    to_wallet_id: 2,
    user_id: 1,
    created_at: 5.days.ago,
    updated_at: 5.days.ago
  },
  {
    amount_from: 20.0000000000,
    amount_to: 0.0003021300,
    rate: 0.000015106699000000,
    status: 2,
    from_wallet_id: 5,
    to_wallet_id: 3,
    user_id: 1,
    created_at: 4.days.ago,
    updated_at: 4.days.ago
  },
  {
    amount_from: 0.0050000000,
    amount_to: 330.9700000000,
    rate: 66195.798301137800000000,
    status: 2,
    from_wallet_id: 3,
    to_wallet_id: 1,
    user_id: 1,
    created_at: 3.days.ago,
    updated_at: 3.days.ago
  },

  # ===== USER 3 (miguel) =====
  {
    amount_from: 3000.0000000000,
    amount_to: 0.0000428100,
    rate: 0.000000014272200000,
    status: 1,
    from_wallet_id: 12,
    to_wallet_id: 13,
    user_id: 3,
    created_at: 2.days.ago,
    updated_at: 2.days.ago
  },
  {
    amount_from: 423.0000000000,
    amount_to: 421.5100000000,
    rate: 0.996500000000000000,
    status: 0,
    from_wallet_id: 15,
    to_wallet_id: 11,
    user_id: 3,
    created_at: 2.days.ago + 2.hours,
    updated_at: 2.days.ago + 2.hours
  },
  {
    amount_from: 132.0000000000,
    amount_to: 0.1247110000,
    rate: 0.000944782700400000,
    status: 1,
    from_wallet_id: 12,
    to_wallet_id: 14,
    user_id: 3,
    created_at: 1.day.ago,
    updated_at: 1.day.ago
  },
  {
    amount_from: 124.0000000000,
    amount_to: 124.0000000000,
    rate: 1.000000000000000000,
    status: 1,
    from_wallet_id: 11,
    to_wallet_id: 14,
    user_id: 3,
    created_at: 1.day.ago + 1.hour,
    updated_at: 1.day.ago + 1.hour
  }
])

puts "Currency exchanges creados exitosamente!"

puts "Agregando exchanges adicionales..."

CurrencyExchange.insert_all([

  # =========================
  # USER 1 (wallets 1..5)
  # =========================

  { amount_from: 250, amount_to: 0.0038, rate: 0.0000152, status: 1, from_wallet_id: 1, to_wallet_id: 3, user_id: 1, created_at: 12.hours.ago, updated_at: 12.hours.ago },
  { amount_from: 0.01, amount_to: 680, rate: 68000, status: 1, from_wallet_id: 3, to_wallet_id: 1, user_id: 1, created_at: 11.hours.ago, updated_at: 11.hours.ago },
  { amount_from: 400, amount_to: 400, rate: 1, status: 1, from_wallet_id: 4, to_wallet_id: 1, user_id: 1, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 150, amount_to: 0.0022, rate: 0.0000148, status: 2, from_wallet_id: 1, to_wallet_id: 3, user_id: 1, created_at: 9.hours.ago, updated_at: 9.hours.ago },
  { amount_from: 300, amount_to: 299, rate: 0.9965, status: 1, from_wallet_id: 1, to_wallet_id: 5, user_id: 1, created_at: 8.hours.ago, updated_at: 8.hours.ago },
  { amount_from: 0.002, amount_to: 130, rate: 65000, status: 0, from_wallet_id: 3, to_wallet_id: 1, user_id: 1, created_at: 7.hours.ago, updated_at: 7.hours.ago },
  { amount_from: 0.01, amount_to: 680, rate: 68000, status: 1, from_wallet_id: 3, to_wallet_id: 1, user_id: 1, created_at: 11.hours.ago, updated_at: 11.hours.ago },
  { amount_from: 400, amount_to: 400, rate: 1, status: 1, from_wallet_id: 4, to_wallet_id: 1, user_id: 1, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 150, amount_to: 0.0022, rate: 0.0000148, status: 2, from_wallet_id: 1, to_wallet_id: 3, user_id: 1, created_at: 9.hours.ago, updated_at: 9.hours.ago },

  # =========================
  # USER 2 (wallets 6..10)
  # =========================

  { amount_from: 20000, amount_to: 22, rate: 0.0011, status: 1, from_wallet_id: 7, to_wallet_id: 6, user_id: 2, created_at: 12.hours.ago, updated_at: 12.hours.ago },
  { amount_from: 100, amount_to: 0.0016, rate: 0.000016, status: 1, from_wallet_id: 6, to_wallet_id: 8, user_id: 2, created_at: 11.hours.ago, updated_at: 11.hours.ago },
  { amount_from: 0.003, amount_to: 180, rate: 60000, status: 1, from_wallet_id: 8, to_wallet_id: 10, user_id: 2, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 250, amount_to: 249.12, rate: 0.9965, status: 2, from_wallet_id: 6, to_wallet_id: 10, user_id: 2, created_at: 9.hours.ago, updated_at: 9.hours.ago },
  { amount_from: 500, amount_to: 500, rate: 1, status: 1, from_wallet_id: 9, to_wallet_id: 6, user_id: 2, created_at: 8.hours.ago, updated_at: 8.hours.ago },
  { amount_from: 120000, amount_to: 132, rate: 0.0011, status: 0, from_wallet_id: 7, to_wallet_id: 6, user_id: 2, created_at: 7.hours.ago, updated_at: 7.hours.ago },
  { amount_from: 0.003, amount_to: 180, rate: 60000, status: 1, from_wallet_id: 8, to_wallet_id: 10, user_id: 2, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 250, amount_to: 249.12, rate: 0.9965, status: 2, from_wallet_id: 6, to_wallet_id: 10, user_id: 2, created_at: 9.hours.ago, updated_at: 9.hours.ago },
  { amount_from: 500, amount_to: 500, rate: 1, status: 1, from_wallet_id: 9, to_wallet_id: 6, user_id: 2, created_at: 8.hours.ago, updated_at: 8.hours.ago },

  # =========================
  # USER 3 (wallets 11..15)
  # =========================

  { amount_from: 500000, amount_to: 555, rate: 0.00111, status: 1, from_wallet_id: 12, to_wallet_id: 11, user_id: 3, created_at: 12.hours.ago, updated_at: 12.hours.ago },
  { amount_from: 300, amount_to: 0.0045, rate: 0.000015, status: 1, from_wallet_id: 11, to_wallet_id: 13, user_id: 3, created_at: 11.hours.ago, updated_at: 11.hours.ago },
  { amount_from: 0.015, amount_to: 990, rate: 66000, status: 1, from_wallet_id: 13, to_wallet_id: 11, user_id: 3, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 1000, amount_to: 1000, rate: 1, status: 1, from_wallet_id: 14, to_wallet_id: 11, user_id: 3, created_at: 9.hours.ago, updated_at: 9.hours.ago },
  { amount_from: 750, amount_to: 748, rate: 0.9965, status: 2, from_wallet_id: 11, to_wallet_id: 15, user_id: 3, created_at: 8.hours.ago, updated_at: 8.hours.ago },
  { amount_from: 200, amount_to: 0.0031, rate: 0.0000155, status: 0, from_wallet_id: 11, to_wallet_id: 13, user_id: 3, created_at: 7.hours.ago, updated_at: 7.hours.ago },
  { amount_from: 0.015, amount_to: 990, rate: 66000, status: 1, from_wallet_id: 13, to_wallet_id: 11, user_id: 3, created_at: 10.hours.ago, updated_at: 10.hours.ago },
  { amount_from: 1000, amount_to: 1000, rate: 1, status: 1, from_wallet_id: 14, to_wallet_id: 11, user_id: 3, created_at: 9.hours.ago, updated_at: 9.hours.ago },
  { amount_from: 750, amount_to: 748, rate: 0.9965, status: 2, from_wallet_id: 11, to_wallet_id: 15, user_id: 3, created_at: 8.hours.ago, updated_at: 8.hours.ago },

])

puts "Exchanges adicionales creados!"