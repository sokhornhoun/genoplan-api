# seed Products
product_count = 0

attributes = {
  name: "ジェノプラン遺伝子検査キット",
  description: 'ジェノプラン遺伝子検査キット',
  price: 29800,
}
product = Product.find_or_initialize_by(name: attributes[:name])
if product.new_record?
  product = Product.new(attributes)
  product.save!
  product_count += 1
end
puts "     --->Seeded #{product_count} Products!"
