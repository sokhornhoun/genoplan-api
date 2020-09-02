# Seed User Loyalty Points
users = User.order('RAND()').take(120)
users.each do |user|
  user.loyalty_points_balance += Faker::Number.between(from: 20, to: 50) * 100
  user.save!
end

puts "     --->Seeded loyalty points for #{users.count} users!"
