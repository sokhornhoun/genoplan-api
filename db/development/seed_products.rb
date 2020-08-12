# seed Products
product_count = 0
100.times do |i|
  restaurant = Faker::Restaurant
  uid = Faker::Number.unique
  attributes = {
    name: "#{restaurant.name} #{uid.number(digits: 5)}",
    description: restaurant.type,
    price: Faker::Number.between(from: 5000, to: 20000),

  }
  product = Product.find_or_initialize_by(name: attributes[:name])
  if product.new_record?
    product = Product.new(attributes)
    product.save!
    product_count = i+1
  end
end
puts "     --->Seeded #{product_count} Products!"