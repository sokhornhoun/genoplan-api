class User < ApplicationRecord
  extend Devise::Models
  include DeviseTokenAuth::Concerns::User
  rolify
end
