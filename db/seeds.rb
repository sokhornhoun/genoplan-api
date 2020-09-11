admin_role = Role.find_or_create_by(name: 'admin')
member_role = Role.find_or_create_by(name: 'member')
merchant_role = Role.find_or_create_by(name: 'merchant')

%w(
  seed_users
  seed_products
  seed_orders
  seed_users_loyalty_points
).each do |seed|
  puts "... Loading seed file: #{seed} ..."
  begin
    require_relative "#{Rails.env.downcase}/#{seed}"
  rescue LoadError
    puts "XXX Error: #{seed} file doesn't exist!!"
  end
end
