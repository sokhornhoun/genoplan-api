source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '2.7.0'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
gem 'rails', '~> 6.0.3', '>= 6.0.3.2'
# Use mysql as the database for Active Record
gem 'mysql2', '>= 0.4.4'
# Use Puma as the app server
gem 'puma', '~> 4.1'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
# gem 'jbuilder', '~> 2.7'
# Use Redis adapter to run Action Cable in production
# gem 'redis', '~> 4.0'
# Use Active Model has_secure_password
# gem 'bcrypt', '~> 3.1.7'

# Use Active Storage variant
# gem 'image_processing', '~> 1.2'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.4.2', require: false

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
# gem 'rack-cors'

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
end

group :development do
  gem 'listen', '~> 3.2'
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  gem 'spring'
  gem 'spring-watcher-listen', '~> 2.0.0'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]

########## GENOPLAN CUSTOM GEMS ##########
# .env
gem 'dotenv-rails'
# devise関連
gem 'devise_token_auth'
# CORS設定
gem 'rack-cors'
gem 'rack-attack'
# Swagger
gem 'rswag-api'
gem 'rswag-ui'
group :test do
  gem 'rspec'
  gem 'rspec-rails'
  gem 'rswag-specs'
end
group :development do
  # Erd
  gem 'rails-erd'
  # Faker
  gem 'faker'
  # Japanese name
  gem 'gimei'
end
# json serializers
gem 'active_model_serializers'
# active_storage validations
gem 'active_storage_validations'
# user role permission
gem 'pundit'
# user role
gem 'rolify'
# soft delete
gem 'discard', '~> 1.2'
#  Google's libphonenumber phone number validation
gem 'telephone_number'
# sendgrid
gem 'sendgrid-ruby'
# image processor
gem "mini_magick"
# aws sdk core
gem "aws-sdk-rails"
gem 'aws-sdk-sns', '~> 1.1'
# delay job
gem "delayed_job_active_record"
gem "daemons"
gem 'delayed_cron_job'
gem 'whenever', require: false
# stripe sdk
gem 'stripe'
# paginator
gem 'kaminari'
# excel, csv
gem 'caxlsx'
gem 'caxlsx_rails'
# enum helper
gem 'enum_help'
#################################
