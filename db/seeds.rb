admin_role = Role.find_or_create_by(name: 'admin')
attributes = {
  password: 'hogehoge',
  password_confirmation: 'hogehoge',
  email: 'admin@genoplan.dev.com',
}
admin = User.new(attributes)
admin.roles << admin_role
admin.skip_confirmation!

if !admin.save
  puts "There was some problems with persisting new admin user:"
  admin.errors.full_messages.each do |error|
    puts error
  end
end
