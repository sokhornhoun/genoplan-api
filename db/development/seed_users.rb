admin_role = Role.find_by(name: 'admin')
member_role = Role.find_by(name: 'member')
merchant_role = Role.find_by(name: 'merchant')

# seed Admins
admin_count = 0
20.times do |i|
  gimei = Gimei.unique.name
  address = Gimei.address
  attributes = {
    email: "admin#{i+1}@mango.dev.com",
    password: 'hogehoge',
    password_confirmation: 'hogehoge',
    first_name_kanji: gimei.first.kanji,
    last_name_kanji: gimei.last.kanji,
    first_name_kana: gimei.first.katakana,
    last_name_kana: gimei.last.katakana,
    post_code: '123-4567',
    prefecture: address.prefecture.kanji,
    city_town: "#{address.city.kanji} #{address.town.kanji }",
    address: '住所(番地・部屋番号)',
  }
  admin = User.find_or_initialize_by(email: attributes[:email])
  if admin.new_record?
    admin = User.new(attributes)
    admin.roles << admin_role
    admin.skip_confirmation!
    admin.save!
    admin_count += 1
  end
end
puts "     --->Seeded #{admin_count} Admin role Users!"

# seed Merchant
member_count = 0
100.times do |i|
  gimei = Gimei.unique.name
  address = Gimei.address
  attributes = {
    email: "member#{i+1}@mango.dev.com",
    password: 'hogehoge',
    password_confirmation: 'hogehoge',
    first_name_kanji: gimei.first.kanji,
    last_name_kanji: gimei.last.kanji,
    first_name_kana: gimei.first.katakana,
    last_name_kana: gimei.last.katakana,
    post_code: '123-4567',
    prefecture: address.prefecture.kanji,
    city_town: "#{address.city.kanji} #{address.town.kanji }",
    address: '住所(番地・部屋番号)',
  }
  member = User.find_or_initialize_by(email: attributes[:email])
  if member.new_record?
    member = User.new(attributes)
    member.roles << member_role
    member.skip_confirmation!
    member.save!
    member_count += 1
  end
end
puts "     --->Seeded #{member_count} Member role Users!"

# seed Members
merchant_count = 0
100.times do |i|
  gimei = Gimei.unique.name
  address = Gimei.address
  attributes = {
    email: "merchant#{i+1}@mango.dev.com",
    password: 'hogehoge',
    password_confirmation: 'hogehoge',
    first_name_kanji: gimei.first.kanji,
    last_name_kanji: gimei.last.kanji,
    first_name_kana: gimei.first.katakana,
    last_name_kana: gimei.last.katakana,
    post_code: '123-4567',
    prefecture: address.prefecture.kanji,
    city_town: "#{address.city.kanji} #{address.town.kanji }",
    address: '住所(番地・部屋番号)',
  }
  merchant = User.find_or_initialize_by(email: attributes[:email])
  if merchant.new_record?
    merchant = User.new(attributes)
    merchant.roles << merchant_role
    merchant.skip_confirmation!
    merchant.save!
    merchant_count += 1
  end
end
puts "     --->Seeded #{merchant_count} Merchant role Users!"
