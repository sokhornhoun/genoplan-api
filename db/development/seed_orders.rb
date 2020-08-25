# Seed Orders
order_count = 0
100.times do |i|
  user = User.order('RAND()').first
  promo_code = user.promotion_codes.first

  order_items = []
  ship_address = {
    first_name_kanji: user.first_name_kanji,
    last_name_kanji: user.last_name_kanji,
    post_code: user.post_code,
    prefecture: user.prefecture,
    city_town: user.city_town,
    address: user.address,
    phone: user.phone,
  }

  # order items
  Faker::Number.between(from: 1, to: 10).times do |i|
    order_items << { 
      id: Faker::Number.between(from: 1, to: 100),
      quantity: Faker::Number.between(from: 1, to: 10)
    }
  end

  # total price
  total_price_details = Product.get_total_price_details(
    items: order_items,
    promo_code: promo_code ? promo_code.code : '',
    points: Faker::Number.between(from: 0, to: 50) * 100
  )

  # attributes
  attributes = {
    user_id: user.id,
    email: user.email,
    token: Faker::Lorem.characters(number: 32),
    customer_id: Faker::Lorem.characters(number: 12),
    payment_gateway: Order.payment_gateways[:stripe],
    sub_total: total_price_details[:sub_total],
    promotion_total: total_price_details[:promotion_total],
    point_total: total_price_details[:point_total],
    tax_total: total_price_details[:tax_total],
    total: total_price_details[:total],
  }

  order = Order.find_or_initialize_by(token: attributes[:token])
  if order.new_record?
    order = Order.new(attributes)
    order.set_ship_address_form_params(ship_address)
    order.paid!
    order_count = i+1
  end
end
puts "     --->Seeded #{order_count} Orders!"
